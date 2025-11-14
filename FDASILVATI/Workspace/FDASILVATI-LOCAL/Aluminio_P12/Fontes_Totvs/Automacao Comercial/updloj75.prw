#INCLUDE "updloj75.ch"
#INCLUDE "Protheus.ch"



Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ   UPDFAT75()	 บ Autor ณ  Vendas Clientes   บ Data ณ  01/12/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Update(SIX, SXB, SX1, SX2 e SX3) Ref. ao Painel de Gestao. 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UpDate                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDLOJ75()
Local clMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionแrios de dados para a "
clMsg += STR0002 //"implementa็ใo do Painel de Gestao referente ao processo de Precifica็ใo.   "

oMainWnd := MSDIALOG():Create()
oMainWnd:cName 		:= "oMainWnd"
oMainWnd:cCaption 	:= STR0003 //"Implementando Configurador do painel de gestใo."
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit 		:= {|| If( Aviso( STR0004, clMsg, {STR0005, STR0006}, 2 ) == 2 , ( Processa({|lEnd| FProc(@lEnd)} , STR0004 ) , oMainWnd:End() ), ( MsgAlert( STR0007 ), oMainWnd:End() ) ) } //"Atualizador de Base"###"Cancelar"###"Prosseguir"###"Atualizador de Base"###"Opera็ใo cancelada!"

oMainWnd:Activate()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FProc(lEnd) 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama rotinas de atualiza็ใo das tabelas SX. 	      			   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FProc(lEnd)
Local clTexto    	:= '' 				//Exibira o log ao final do processo
Local clMask     	:= STR0008 //"Arquivos Texto (*.TXT) |*.txt|"
Local nlI        	:= 0                //Contador para laco
Local alRecnoSM0 	:= {}
Local llOpen     	:= .F. 				//Retorna se conseguiu acesso exclusivo a base de dados

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc(STR0009) //"Verificando integridade dos dicionแrios...."
Conout(STR0009) //"Verificando integridade dos dicionแrios...."

If (llOpen := MyOpenSm0Ex())
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		If ( nlI := Ascan( alRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no alRecnoSM0 se a empresa for diferente
			aAdd(alRecnoSM0,{Recno(),M0_CODIGO,{}})
			nlI := Len(alRecnoSM0)
		EndIf
		aAdd( alRecnoSM0[nlI,3], SM0->M0_CODFIL )
		dbSkip()
	EndDo
	
	If llOpen
		For nlI := 1 To Len(alRecnoSM0)
			SM0->(dbGoto(alRecnoSM0[nlI,1]))
			RpcSetType(3)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
			
			clTexto += Replicate("-",128)+CHR(13)+CHR(10)
			clTexto += STR0010+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de arquivos.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ProcRegua(nlI)
			IncProc(STR0010+SM0->M0_CODIGO+SM0->M0_NOME) //"Empresa : "
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณLimpa chaves unicas e indices para atualiza็ใo qdo necessario       |
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0011) //"Inํcio - Verificando chaves primแrias e ํndices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0011) //"Inํcio - Verificando chaves primแrias e ํndices..."
			clTexto += STR0012+CHR(13)+CHR(10) //"Verificando chaves primแrias e ํndices..."
			
			GACLimpaSX()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0013) //"Fim - Verificando chaves primแrias e ํndices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0013) //"Fim - Verificando chaves primแrias e ํndices..."
			
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de perguntas.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0014) //"Inํcio - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0014) //"Inํcio - Analisando Dicionario de Perguntas..."
			clTexto += STR0015+CHR(13)+CHR(10) //"Analisando Dicionario de Perguntas..."
			
			AtuSX1()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - Analisando Dicionario de Perguntas..."
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de arquivos.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0017) //"Inํcio - Dicionario de Arquivos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0017) //"Inํcio - Dicionario de Arquivos"
			clTexto += STR0018+CHR(13)+CHR(10) //"Analisando Dicionario de Arquivos..."
			
			AtuSX2()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - Dicionario de Arquivos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - Dicionario de Arquivos"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0020) //"Inํcio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0020) //"Inํcio - Dicionario de Dados"
			clTexto += STR0021+CHR(13)+CHR(10) //"Analisando Dicionario de Dados..."
			
			AtuSX3()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0022) //"Fim - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0022) //"Fim - Dicionario de Dados"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza parametros.           ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0023) //"Inํcio - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0023) //"Inํcio - Parametros"
			clTexto += STR0024+CHR(13)+CHR(10) //"Analisando Parametros..."
			
			AtuSX6()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0025) //"Fim - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0025) //"Fim - Parametros"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os gatilhos.          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0026) //"Inํcio - Gatilhos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0026) //"Inํcio - Gatilhos"
			clTexto += STR0027+CHR(13)+CHR(10) //"Analisando Gatilhos..."
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0028) //"Fim - Gatilhos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0028) //"Fim - Gatilhos"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os ํndices.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0029) //"Inํcio - ํndices"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0029) //"Inํcio - ํndices"
			clTexto += STR0030+CHR(13)+CHR(10) //"Analisando arquivos de ํndices. "
			
			AtuSIX()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0031) //"Fim - ํndices"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0031) //"Fim - ํndices"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Consultas  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0032) //"Inํcio - Consultas Padroes"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0032) //"Inํcio - Consultas Padroes"
			clTexto += STR0033+CHR(13)+CHR(10) //"Analisando consultas padroes..."
			
			AtuSXB()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - Consultas Padroes"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - Consultas Padroes"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Menus      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Ajustando menus"
			//			clTexto += MenuEIC()
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0036) //"Fim - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0036) //"Fim - Ajustando menus"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChamar o alias de todas as tabelas alteradas para for็ar a cria็ใo  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0037) //"Inํcio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0037) //"Inํcio - Abrindo Tabelas"
			
			dbSelectArea("MB9")
			dbSelectArea("MBA")
			dbSelectArea("MBB")
			dbSelectArea("MBC")
			dbSelectArea("MBD")
			dbSelectArea("MBE")
			dbSelectArea("MBG")
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0038) //"Fim - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0038) //"Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( llOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		Next nlI
		
		If llOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0039 ) //"Atualiza็ใo Concluํda."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0039 ) //"Atualiza็ใo Concluํda."
			
			clTexto := STR0040+CHR(13)+CHR(10)+clTexto //"Log da Atualiza็ใo "
			__clFileLog := MemoWrite(Criatrab(,.f.)+".LOG",clTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0041 From 3,0 to 340,417 PIXEL //"Atualizacao Concluํda."
			@ 5,5 GET oMemo  VAR clTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont		:=oFont
			
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (clFile:=cGetFile(clMask,""),If(clFile="",.t.,MemoWrite(clFile,clTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			
			ACTIVATE MSDIALOG oDlg CENTER
		EndIf
	EndIf
EndIf

Return(.T.)


//////////////////////////////////////////////////////////////////////////////////////////////////////////

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSX1() 	 บAutor  ณ   Vendas Clientes  บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Tabela(SX1)	    			   						   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSX1()
Local alSX1    		:= {}
Local alPHelpPor 	:= {}
Local alHelpEng 	:= {}
Local alHelpSpa 	:= {}
Local nlI		 	:= 0

aAdd(alPHelpPor,STR0042) //"C๓digo da Filial Inicial."

aAdd(alHelpEng,STR0042) //"C๓digo da Filial Inicial."

aAdd(alHelpSpa,STR0042) //"C๓digo da Filial Inicial."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"01"				,;		//X1_ORDEM
STR0043	,;		//X1_PERGUNT //"Filial Inicial"
STR0043	,;		//X1_PERSPA //"Filial Inicial"
STR0043	,;		//X1_PERENG //"Filial Inicial"
"MV_CH1"			,;		//X1_VARIAVL
"C"					,;		//X1_TIPO
FWSizeFilial()		,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
""					,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR01"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0044) //"C๓digo da Filial Final."
aAdd(alHelpEng,STR0044) //"C๓digo da Filial Final."
aAdd(alHelpSpa,STR0044) //"C๓digo da Filial Final."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"02"				,;		//X1_ORDEM
STR0045		,;		//X1_PERGUNT //"Filial Final"
STR0045		,;		//X1_PERSPA //"Filial Final"
STR0045		,;		//X1_PERENG //"Filial Final"
"MV_CH2"			,;		//X1_VARIAVL
"C"					,;		//X1_TIPO
FWSizeFilial()		,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
""					,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR02"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0046) //"C๓digo do Grupo de Filiais."
aAdd(alHelpEng,STR0046) //"C๓digo do Grupo de Filiais."
aAdd(alHelpSpa,STR0046) //"C๓digo do Grupo de Filiais."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"03"				,;		//X1_ORDEM
STR0047	    ,;  	//X1_PERGUNT //"Grp. Filiais"
STR0047	    ,;  	//X1_PERSPA //"Grp. Filiais"
STR0047	    ,;	    //X1_PERENG //"Grp. Filiais"
"MV_CH3"			,;		//X1_VARIAVL
"C"					,;		//X1_TIPO
3					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
"SAU"				,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR03"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0048) //"C๓digo do Lote Inicial."
aAdd(alHelpEng,STR0048) //"C๓digo do Lote Inicial."
aAdd(alHelpSpa,STR0048) //"C๓digo do Lote Inicial."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"04"				,;		//X1_ORDEM
STR0049		,;		//X1_PERGUNT //"Lote Inicial"
STR0049		,; 		//X1_PERSPA //"Lote Inicial"
STR0049		,; 		//X1_PERENG //"Lote Inicial"
"MV_CH4"			,;		//X1_VARIAVL
"C"					,;		//X1_TIPO
18					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
"MBE"				,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR04"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0050) //"C๓digo do Lote Final."
aAdd(alHelpEng,STR0050) //"C๓digo do Lote Final."
aAdd(alHelpSpa,STR0050) //"C๓digo do Lote Final."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"05"				,;		//X1_ORDEM
STR0051		,;		//X1_PERGUNT //"Lote Final"
STR0051		,; 		//X1_PERSPA //"Lote Final"
STR0051		,; 		//X1_PERENG //"Lote Final"
"MV_CH5"			,;		//X1_VARIAVL
"C"					,;		//X1_TIPO
18					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
"MBE"				,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR05"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0052) //"Data de Inํcio da Vig๊ncia."
aAdd(alHelpEng,STR0052) //"Data de Inํcio da Vig๊ncia."
aAdd(alHelpSpa,STR0052) //"DAta de Inํcio da Vig๊ncia."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"06"				,;		//X1_ORDEM
STR0053	,;		//X1_PERGUNT //"Do Inicio Vig."
STR0053	,; 		//X1_PERSPA //"Do Inicio Vig."
STR0053	,; 		//X1_PERENG //"Do Inicio Vig."
"MV_CH6"			,;		//X1_VARIAVL
"D"					,;		//X1_TIPO
8					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
""					,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR06"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP


alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0054) //"Data At้ Inํcio da Vig๊ncia."
aAdd(alHelpEng,STR0054) //"Data At้ Inํcio da Vig๊ncia."
aAdd(alHelpSpa,STR0054) //"DAta At้ Inํcio da Vig๊ncia."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"07"				,;		//X1_ORDEM
STR0055	,;		//X1_PERGUNT //"At้ Inicio Vig."
STR0055	,; 		//X1_PERSPA //"At้ Inicio Vig."
STR0055	,; 		//X1_PERENG //"At้ Inicio Vig."
"MV_CH7"			,;		//X1_VARIAVL
"D"					,;		//X1_TIPO
8					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"G"					,;		//X1_GSC
""					,;		//X1_VALID
""					,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR07"			,;		//X1_VAR01
""					,;		//X1_DEF01
""					,;		//X1_DEFSPA1
""					,;  	//X1_DEFENG1
""					,;		//X1_CNT01
""					,;		//X1_DEF02
""					,;		//X1_DEFSPA2
""					,;		//X1_DEFENG2
""					,;		//X1_DEF03
""					,;		//X1_DEFSPA3
""					,;		//X1_DEFENG3
""					,;		//X1_DEF04
""					,;		//X1_DEFSPA4
""					,;		//X1_DEFENG4
""					,;		//X1_DEF05
""					,;		//X1_DEFSPA5
""					,;		//X1_DEFENG5
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP

alPHelpPor 	:= {}
alHelpEng 	:= {}
alHelpSpa 	:= {}

aAdd(alPHelpPor,STR0056) //"Considera qual status se encontra o lote."
aAdd(alHelpEng,STR0056) //"Considera qual status se encontra o lote."
aAdd(alHelpSpa,STR0056) //"Considera qual status se encontra o lote."

aAdd(alSX1,{"LOJA302" 	,;		//X1_GRUPO
"08"				,;		//X1_ORDEM
STR0057	,;		//X1_PERGUNT //"Considerar Status"
STR0057	,; 		//X1_PERSPA //"Considerar Status"
STR0057	,; 		//X1_PERENG //"Considerar Status"
"MV_CH8"			,;		//X1_VARIAVL
"N"					,;		//X1_TIPO
1					,;		//X1_TAMANHO
0					,;		//X1_DECIMAL
0					,;		//X1_PRESEL
"C"					,;		//X1_GSC
""					,;		//X1_VALID
""					,;		//X1_F3
""					,;		//X1_GRPSXG
""					,;		//X1_PYME
"MV_PAR08"			,;		//X1_VAR01
STR0058			,;		//X1_DEF01 //"Aberto"
STR0058			,;		//X1_DEFSPA1 //"Aberto"
STR0058			,;  	//X1_DEFENG1 //"Aberto"
""					,;		//X1_CNT01
STR0059		,;		//X1_DEF02 //"Imp. Antec."
STR0059		,;		//X1_DEFSPA2 //"Imp. Antec."
STR0059		,;		//X1_DEFENG2 //"Imp. Antec."
STR0060			,;		//X1_DEF03 //"Liberado"
STR0060			,;		//X1_DEFSPA3 //"Liberado"
STR0060			,;		//X1_DEFENG3 //"Liberado"
STR0061			,;		//X1_DEF04 //"Executado"
STR0061			,;		//X1_DEFSPA4 //"Executado"
STR0061			,;		//X1_DEFENG4 //"Executado"
STR0062			,;		//X1_DEF05 //"Falhou"
STR0062			,;		//X1_DEFSPA5 //"Falhou"
STR0062			,;		//X1_DEFENG5 //"Falhou"
alPHelpPor			,;		//aHelpPor
alHelpEng			,;		//aHelpEng
alHelpSpa			,;  	//aHelpSpa
""					})		//X1_HELP


For nlI := 1 To Len(alSX1)
	If !Empty(alSX1[nlI,1])
		PutSx1(	alSX1[nlI,1]  ,alSX1[nlI,2]  ,alSX1[nlI,3]  ,alSX1[nlI,4] , alSX1[nlI,5]  ,alSX1[nlI,6]	,;
		alSX1[nlI,7]  ,alSX1[nlI,8]  ,alSX1[nlI,9]  ,alSX1[nlI,10], alSX1[nlI,11] ,alSX1[nlI,12]	,;
		alSX1[nlI,13] ,alSX1[nlI,14] ,alSX1[nlI,15] ,alSX1[nlI,16], alSX1[nlI,17] ,alSX1[nlI,18]	,;
		alSX1[nlI,19] ,alSX1[nlI,20] ,alSX1[nlI,21] ,alSX1[nlI,22], alSX1[nlI,23] ,alSX1[nlI,24]	,;
		alSX1[nlI,25] ,alSX1[nlI,26] ,alSX1[nlI,27] ,alSX1[nlI,28], alSX1[nlI,29] ,alSX1[nlI,30]	,;
		alSX1[nlI,31] ,alSX1[nlI,32] ,alSX1[nlI,33] ,alSX1[nlI,34], alSX1[nlI,35] ,alSX1[nlI,36])
	EndIf
Next nlI

Return

//////////////////////////////////////////////////////////////////////////////////////////////////////////

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSX2() 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Tabela(SX2)   			   						 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSX2()
Local alSX2   	:= {}							//Array que contem as informacoes das tabelas
Local alEstrut	:= {}							//Array que contem a estrutura da tabela SX2
Local nlI      	:= 0							//Contador para laco
Local nlJ      	:= 0							//Contador para laco
Local clAlias 	:= ''     						//Nome da tabela
Local clNome    := ''							//String para nome da empresa e filial

dbSelectArea("SX2")
SX2->(DbSetOrder(1))

clNome := Substr(SX2->X2_ARQUIVO,4,5)

alEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
"X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}


aAdd(alSX2,{"MB9" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MB9"+clNome		   				,;		//X2_ARQUIVO
STR0063			,;	    //X2_NOME //"PACOTES DE ATUALIZACOES"
STR0063			,;	    //X2_NOMESPA //"PACOTES DE ATUALIZACOES"
STR0063			,;	    //X2_NOMEENG //"PACOTES DE ATUALIZACOES"
0 									,;		//X2_DELET
"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

aAdd(alSX2,{"MBA" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBA"+clNome		   				,;		//X2_ARQUIVO
STR0064		,;	    //X2_NOME //"DETALHES PACOTES ATUALIZACOES"
STR0064		,;	    //X2_NOMESPA //"DETALHES PACOTES ATUALIZACOES"
STR0064		,;	    //X2_NOMEENG //"DETALHES PACOTES ATUALIZACOES"
0 									,;		//X2_DELET
"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

aAdd(alSX2,{"MBB" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBB"+clNome		   				,;		//X2_ARQUIVO
STR0065					,;	    //X2_NOME //"EVENTOS DO PACOTE"
STR0065					,;	    //X2_NOMESPA //"EVENTOS DO PACOTE"
STR0065					,;	    //X2_NOMEENG //"EVENTOS DO PACOTE"
0 									,;		//X2_DELET
"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})	    //X2_PYME

aAdd(alSX2,{"MBC" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBC"+clNome		   				,;		//X2_ARQUIVO
STR0066	,;	    //X2_NOME //"RELACIONAMENTO EVENTOS X ACOES"
STR0066	,;	    //X2_NOMESPA //"RELACIONAMENTO EVENTOS X ACOES"
STR0066	,;	    //X2_NOMEENG //"RELACIONAMENTO EVENTOS X ACOES"
0 									,;		//X2_DELET
"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

aAdd(alSX2,{"MBD" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBD"+clNome		   				,;		//X2_ARQUIVO
STR0067		,;	    //X2_NOME //"ACOES DOS EVENTOS DO PACOTE"
STR0067		,;	    //X2_NOMESPA //"ACOES DOS EVENTOS DO PACOTE"
STR0067		,;	    //X2_NOMEENG //"ACOES DOS EVENTOS DO PACOTE"
0 									,;		//X2_DELET
"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

aAdd(alSX2,{"MBE" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBE"+clNome		   				,;		//X2_ARQUIVO
STR0068				,;	    //X2_NOME //"LOTES DE ATUALIZACOES"
STR0068				,;	    //X2_NOMESPA //"LOTES DE ATUALIZACOES"
STR0068				,;	    //X2_NOMEENG //"LOTES DE ATUALIZACOES"
0 									,;		//X2_DELET
"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

aAdd(alSX2,{"MBG" 								,; 		//X2_CHAVE
""    								,;		//X2_PATH
"MBG"+clNome		   				,;		//X2_ARQUIVO
STR0069	,;	    //X2_NOME //"DADOS PARA IMPRESSAO DE ETIQUETAS"
STR0069 ,;	    //X2_NOMESPA //"DADOS PARA IMPRESSAO DE ETIQUETAS"
STR0069 ,;	    //X2_NOMEENG //"DADOS PARA IMPRESSAO DE ETIQUETAS"
0 									,;		//X2_DELET
"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
""									,;		//X2_TTS
""									,;		//X2_ROTINA
""									,;		//X2_UNICO
""									})		//X2_PYME

For nlI := 1 To Len(alSX2)
	If !Empty(alSX2[nlI][1])
		If SX2->( !dbSeek(alSX2[nlI,1]) )
			If !(alSX2[nlI,1]$clAlias)
				clAlias += alSX2[nlI,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For nlJ :=1 To Len(alSX2[nlI])
				If FieldPos(alEstrut[nlJ]) > 0
					FieldPut(FieldPos(alEstrut[nlJ]),alSX2[nlI,nlJ])
				EndIf
			Next nlJ
			MsUnLock()
		EndIf
	Endif
Next nlI

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSX3() 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Campos(SX3)				   						 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSX3()
Local alSX3          := {}				//Array com os campos das tabelas
Local alEstrut       := {}              //Array com a estrutura da tabela SX3
Local alPHelpPor	 := {}
Local alPHelpEng	 := {}
Local alPHelpSpa	 := {}
Local alArqUpd	 	 := {}
Local nlI            := 0				//Laco para contador
Local nlJ            := 0				//Laco para contador
Local llSX3	         := .F.             //Indica se houve atualizacao
Local cAlias         := ""				//String para utilizacao do noem da tabela
Local clUsadoKey	 := ""				//String que servira para cadastrar um campo como "USADO" em campos chave
Local clReservKey	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local clUsadoObr	 := ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local clReservObr	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local clUsadoOpc	 := ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local clReservOpc	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local clUsadoNao	 := ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local clReservNao	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_COD") ) //Este campo eh chave
	clUsadoKey	:= SX3->X3_USADO
	clReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	clUsadoObr	:= SX3->X3_USADO
	clReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	clUsadoOpc	:= SX3->X3_USADO
	clReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	clUsadoNao	:= SX3->X3_USADO
	clReservNao	:= SX3->X3_RESERV
EndIf

alEstrut:= { "X3_ARQUIVO",	"X3_ORDEM"  ,	"X3_CAMPO"  ,	"X3_TIPO"   ,	"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO" ,	"X3_TITSPA" ,	"X3_TITENG" ,;
"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",	"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",	"X3_F3"     ,	"X3_NIVEL"  ,;
"X3_RESERV" ,	"X3_CHECK"  ,	"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,	"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",;
"X3_CBOX"   ,	"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,	"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER" ,	"X3_PYME"}


aAdd(alSX3,{"MB9"					,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MB9_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   			,; 			//X3_TITULO //"Filial"
STR0070						,;  		//X3_TITSPA //"Filial"
STR0070						,;      	//X3_TITENG //"Filial"
STR0071				,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071				,;			//X3_DESCSPA //"Filial do Sistema"
STR0071				,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
""						  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
1								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
""								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"


PutHelp("PMB9_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MB9"					,;			//X3_ARQUIVO
"02"							,;			//X3_ORDEM
"MB9_BECOD"				   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
18								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0072   				   		,; 			//X3_TITULO //"Num.Lote"
STR0072					  		,;  		//X3_TITSPA //"Num.Lote"
STR0072			   		  		,;      	//X3_TITENG //"Num.Lote"
STR0073    		   				,;	   		//X3_DESCRIC //"Numero do Lote"
STR0073 			   			,;			//X3_DESCSPA //"Numero do Lote"
STR0073 			   			,;			//X3_DESCENG //"Numero do Lote"
"999999999999999999"			,;			//X3_PICTURE
""							   	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""  							,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME


AADD(alPHelpPor,STR0073) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0073) //"Filial do Sistema"

AAdd(alPHelpEng,STR0073) //"Filial do Sistema"


PutHelp("PMB9_BECOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MB9"					,;		//X3_ARQUIVO
"03"							,;		//X3_ORDEM
"MB9_BBCOD"					   	,;		//X3_CAMPO
"C"								,;		//X3_TIPO
18								,;		//X3_TAMANHO
0								,;		//X3_DECIMAL
STR0074 	   			   		,; 		//X3_TITULO //"Cod.Evento"
STR0074		 		   			,;  	//X3_TITSPA //"Cod.Evento"
STR0074	   	  		   			,;  	//X3_TITENG //"Cod.Evento"
STR0075			   				,;		//X3_DESCRIC //"Codigo do Evento"
STR0075			   				,;		//X3_DESCSPA //"Codigo do Evento"
STR0075			  				,;		//X3_DESCENG //"Codigo do Evento"
"999999999999999999"			,;		//X3_PICTURE
""							   	,;		//X3_VALID
clUsadoObr						,;		//X3_USADO
""							   	,;		//X3_RELACAO
""								,; 		//X3_F3
0								,;		//X3_NIVEL
clReservObr						,;		//X3_RESERV
""								,;		//X3_CHECK
""								,; 		//X3_TRIGGER
""								,; 		//X3_PROPRI
"N"								,;  	//X3_BROWSE
"A"								,;		//X3_VISUAL
"R"								,;  	//X3_CONTEXT
"ว"								,;  	//X3_OBRIGAT
""								,;		//X3_VLDUSER
""								,; 		//X3_CBOX
""								,;  	//X3_CBOXSPA
""								,;		//X3_CBOXENG
""								,;  	//X3_PICTVAR
""								,;		//X3_WHEN
""								,;  	//X3_INIBRW
""								,;  	//X3_GRPSXG
""								,;  	//X3_FOLDER
""								}) 		//X3_PYME

AADD(alPHelpPor,STR0076) //"C๓digo do Evento"
AADD(alPHelpEng,STR0076) //"C๓digo do Evento"
AADD(alPHelpSpa,STR0076) //"C๓digo do Evento"

PutHelp("PMB9_BBCOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MB9"					,;			//X3_ARQUIVO
"04"							,;			//X3_ORDEM
"MB9_DATA"				   		,;			//X3_CAMPO
"D"								,;			//X3_TIPO
8								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0077			   				,; 			//X3_TITULO //"Data"
STR0077							,;  		//X3_TITSPA //"Data"
STR0077				   			,;      	//X3_TITENG //"Data"
STR0078				,;	   		//X3_DESCRIC //"Data do pacote"
STR0078				,;			//X3_DESCSPA //"Data do pacote"
STR0078				,;			//X3_DESCENG //"Data do pacote"
""					   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							   	,;			//X3_RELACAO
""								,; 			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,; 			//X3_TRIGGER
""								,; 			//X3_PROPRI
"N"								,;  		//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;  		//X3_CONTEXT
"ว"								,; 		 	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0079) //"Data que foi gerado o pacote."
AADD(alPHelpEng,STR0079) //"Data que foi gerado o pacote."
AADD(alPHelpSpa,STR0079) //"Data que foi gerado o pacote."

PutHelp("PMB9_DATA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MB9"					,;			//X3_ARQUIVO
"05"							,;			//X3_ORDEM
"MB9_STATUS"			   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
1								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0080						,; 			//X3_TITULO //"Status"
STR0080						,;  		//X3_TITSPA //"Status"
STR0080			   			,;      	//X3_TITENG //"Status"
STR0081 				,;	   		//X3_DESCRIC //"Status do pacote"
STR0081 				,;			//X3_DESCSPA //"Status do pacote"
STR0081				,;			//X3_DESCENG //"Status do pacote"
""					   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
STR0082,;      	//X3_CBOX //"1=Em Libera็ใo;2=Aguarda Execu็เo;3=Exec.Parcialmente;4=Executado;5=Falhou"
STR0082,;      	//X3_CBOXSPA //"1=Em Libera็ใo;2=Aguarda Execu็เo;3=Exec.Parcialmente;4=Executado;5=Falhou"
STR0082,;			//X3_CBOXENG //"1=Em Libera็ใo;2=Aguarda Execu็เo;3=Exec.Parcialmente;4=Executado;5=Falhou"
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0083) //"Status do pacote."

AAdd(alPHelpSpa,STR0083) //"Status do pacote."

AAdd(alPHelpEng,STR0083) //"Status do pacote."

PutHelp("PMB9_STATUS",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MB9"					,;			//X3_ARQUIVO
"06"							,;			//X3_ORDEM
"MB9_ID"				   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
20								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0084							,; 			//X3_TITULO //"ID"
STR0084							,;  		//X3_TITSPA //"ID"
STR0084			   	  			,;      	//X3_TITENG //"ID"
STR0085			,;	   		//X3_DESCRIC //"ID do Pacote no Lote"
STR0085			,;			//X3_DESCSPA //"ID do Pacote no Lote"
STR0085			,;			//X3_DESCENG //"ID do Pacote no Lote"
""					   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"V"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""		 						,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0086) //"ID do Pacote no Lote."

AAdd(alPHelpSpa,STR0086) //"ID do Pacote no Lote."

AAdd(alPHelpEng,STR0086) //"ID do Pacote no Lote."

PutHelp("PMB9_ID",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBA_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   			,; 			//X3_TITULO //"Filial"
STR0070						,;  		//X3_TITSPA //"Filial"
STR0070						,;      	//X3_TITENG //"Filial"
STR0071				,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071				,;			//X3_DESCSPA //"Filial do Sistema"
STR0071				,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
""						  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
1								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
""								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME


AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"

PutHelp("PMBA_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"02"							,;			//X3_ORDEM
"MBA_BECOD"					   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
18								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0072   					,; 			//X3_TITULO //"Num.Lote"
STR0072   					,;  		//X3_TITSPA //"Num.Lote"
STR0072						,;      	//X3_TITENG //"Num.Lote"
STR0073				,;	   		//X3_DESCRIC //"Numero do Lote"
STR0073				,;			//X3_DESCSPA //"Numero do Lote"
STR0073				,;			//X3_DESCENG //"Numero do Lote"
"999999999999999999" 		,;			//X3_PICTURE
""						  		,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		//X3_PYME

AADD(alPHelpPor,STR0087) //"N๚mero do Lote"

AAdd(alPHelpSpa,STR0087) //"N๚mero do Lote"

AAdd(alPHelpEng,STR0087) //"N๚mero do Lote"


PutHelp("PMBA_BECOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"03"							,;			//X3_ORDEM
"MBA_BBCOD"				   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
7	   							,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0074					,; 			//X3_TITULO //"Cod.Evento"
STR0074					,;  		//X3_TITSPA //"Cod.Evento"
STR0074					,;      	//X3_TITENG //"Cod.Evento"
STR0075				,;	   		//X3_DESCRIC //"Codigo do Evento"
STR0075 				,;			//X3_DESCSPA //"Codigo do Evento"
STR0075 				,;			//X3_DESCENG //"Codigo do Evento"
"9999999"		   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""									})		//X3_PYME

AADD(alPHelpPor,STR0076) //"C๓digo do Evento"

AAdd(alPHelpSpa,STR0076) //"C๓digo do Evento"

AAdd(alPHelpEng,STR0076) //"C๓digo do Evento"


PutHelp("PMBA_BBCOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"04"							,;			//X3_ORDEM
"MBA_BDCOD"				   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
7								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0088		   				,; 			//X3_TITULO //"Cod.Acao"
STR0088						,;  		//X3_TITSPA //"Cod.Acao"
STR0088	   					,;      	//X3_TITENG //"Cod.Acao"
STR0089				,;	   		//X3_DESCRIC //"Codigo da Acao"
STR0089				,;			//X3_DESCSPA //"Codigo da Acao"
STR0089				,;			//X3_DESCENG //"Codigo da Acao"
"9999999"		   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr					   	,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""									})		//X3_PYME

AADD(alPHelpPor,STR0090) //"C๓digo que identifica a A็ใo"

AAdd(alPHelpSpa,STR0090) //"C๓digo que identifica a A็ใo"

AAdd(alPHelpEng,STR0090) //"C๓digo que identifica a A็ใo"

PutHelp("PMBA_BDCOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"05"							,;			//X3_ORDEM
"MBA_CODIGO"			   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
18								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0091					,; 			//X3_TITULO //"Cod.Detalhe"
STR0091					,;  		//X3_TITSPA //"Cod.Detalhe"
STR0091					,;      	//X3_TITENG //"Cod.Detalhe"
STR0092 	,;	   		//X3_DESCRIC //"Codigo do detalhe do pacote"
STR0092	,;			//X3_DESCSPA //"Codigo do detalhe do pacote"
STR0092	,;			//X3_DESCENG //"Codigo do detalhe do pacote"
"999999999999999999"	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr					   	,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0093) //"C๓digo do detalhe do pacote"

AAdd(alPHelpSpa,STR0093) //"C๓digo do detalhe do pacote"

AAdd(alPHelpEng,STR0093) //"C๓digo do detalhe do pacote"

PutHelp("PMBA_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"06"							,;			//X3_ORDEM
"MBA_CODPRO"			   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
TamSX3("B1_COD")[1]				,;			//X3_TAMANHO
0				   				,;			//X3_DECIMAL
STR0094					,; 			//X3_TITULO //"Cod.Produto"
STR0094					,;  		//X3_TITSPA //"Cod.Produto"
STR0094					,;      	//X3_TITENG //"Cod.Produto"
STR0095				,;	   		//X3_DESCRIC //"Codigo do produto"
STR0095 	   		,;			//X3_DESCSPA //"Codigo do produto"
STR0095				,;			//X3_DESCENG //"Codigo do produto"
"@!"					   	 	,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr					   	,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"030"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0096) //"C๓digo do produto"

AAdd(alPHelpSpa,STR0096) //"C๓digo do produto"

AAdd(alPHelpEng,STR0096) //"C๓digo do produto"

PutHelp("PMBA_CODPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"07"							,;			//X3_ORDEM
"MBA_FILPRO"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0097					,; 			//X3_TITULO //"Filial Prod."
STR0097		   			,;  		//X3_TITSPA //"Filial Prod."
STR0097					,;      	//X3_TITENG //"Filial Prod."
STR0098				,;	   		//X3_DESCRIC //"Filial do Produto"
STR0098				,;			//X3_DESCSPA //"Filial do Produto"
STR0098				,;			//X3_DESCENG //"Filial do Produto"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		//X3_PYME

AADD(alPHelpPor,STR0098) //"Filial do Produto"

AAdd(alPHelpSpa,STR0098) //"Filial do Produto"

AAdd(alPHelpEng,STR0098) //"Filial do Produto"

PutHelp("PMBA_FILPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"08"							,;			//X3_ORDEM
"MBA_STATUS"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
1								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0080						,; 			//X3_TITULO //"Status"
STR0080	   					,;  		//X3_TITSPA //"Status"
STR0080						,;      	//X3_TITENG //"Status"
STR0099		,;	   		//X3_DESCRIC //"Status da a็ใo do pacote"
STR0099		,;			//X3_DESCSPA //"Status da a็ใo do pacote"
STR0099		,;			//X3_DESCENG //"Status da a็ใo do pacote"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
STR0100,;      	//X3_CBOX //"1=Em Libera็ใo;2=Aguard.Execu็ใo;3=A็ใo Executada;4=A็ใo Falhou"
STR0100,;      	//X3_CBOXSPA //"1=Em Libera็ใo;2=Aguard.Execu็ใo;3=A็ใo Executada;4=A็ใo Falhou"
STR0100,;			//X3_CBOXENG //"1=Em Libera็ใo;2=Aguard.Execu็ใo;3=A็ใo Executada;4=A็ใo Falhou"
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0099) //"Status da a็ใo do pacote"

AAdd(alPHelpSpa,STR0099) //"Status da a็ใo do pacote"

AAdd(alPHelpEng,STR0099) //"Status da a็ใo do pacote"

PutHelp("PMBA_STATUS",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"09"							,;			//X3_ORDEM
"MBA_DATA"		  			   	,;			//X3_CAMPO
"D"								,;			//X3_TIPO
8								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0077							,; 			//X3_TITULO //"Data"
STR0077	   						,;  		//X3_TITSPA //"Data"
STR0077							,;      	//X3_TITENG //"Data"
STR0101		,;	   		//X3_DESCRIC //"Data da a็ใo do pacote"
STR0101		,;			//X3_DESCSPA //"Data da a็ใo do pacote"
STR0101		,;			//X3_DESCENG //"Data da a็ใo do pacote"
""					   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		//X3_PYME

AADD(alPHelpPor,STR0101) //"Data da a็ใo do pacote"

AAdd(alPHelpSpa,STR0101) //"Data da a็ใo do pacote"

AAdd(alPHelpEng,STR0101) //"Data da a็ใo do pacote"

PutHelp("PMBA_DATA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"10"							,;			//X3_ORDEM
"MBA_HORA"					   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
5								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0102							,; 			//X3_TITULO //"Hora"
STR0102		   					,;  		//X3_TITSPA //"Hora"
STR0102							,;      	//X3_TITENG //"Hora"
STR0103		,;	   		//X3_DESCRIC //"Hora da a็ใo do pacote"
STR0103		,;			//X3_DESCSPA //"Hora da a็ใo do pacote"
STR0103		,;			//X3_DESCENG //"Hora da a็ใo do pacote"
"99:99"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})	   		//X3_PYME

AADD(alPHelpPor,STR0103) //"Hora da a็ใo do pacote"

AAdd(alPHelpSpa,STR0103) //"Hora da a็ใo do pacote"

AAdd(alPHelpEng,STR0103) //"Hora da a็ใo do pacote"

PutHelp("PMBA_HORA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"11"							,;			//X3_ORDEM
"MBA_USBAIX"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
15								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0104						,; 			//X3_TITULO //"Usuario"
STR0104	   					,;  		//X3_TITSPA //"Usuario"
STR0104						,;      	//X3_TITENG //"Usuario"
STR0105	,;	   		//X3_DESCRIC //"Usuario que efetuou a baixa"
STR0105	,;			//X3_DESCSPA //"Usuario que efetuou a baixa"
STR0105	,;			//X3_DESCENG //"Usuario que efetuou a baixa"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0106) //"Usuแrio que efetuou a baixa"

AAdd(alPHelpSpa,STR0106) //"Usuแrio que efetuou a baixa"

AAdd(alPHelpEng,STR0106) //"Usuแrio que efetuou a baixa"

PutHelp("PMBA_USBAIX",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"				,;			//X3_ARQUIVO
"12"							,;			//X3_ORDEM
"MBA_FILTAB"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial()					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0107				,; 			//X3_TITULO //"Fil. Pre-Tab."
STR0107				,;  		//X3_TITSPA //"Fil. Pre-Tab."
STR0107				,;      	//X3_TITENG //"Fil. Pre-Tab."
STR0108	,;	   		//X3_DESCRIC //"Filial da Pre-Tabela de pre็o"
STR0108	,;			//X3_DESCSPA //"Filial da Pre-Tabela de pre็o"
STR0108	,;			//X3_DESCENG //"Filial da Pre-Tabela de pre็o"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0109) //"Filial da Pr้-Tabela de pre็o."

AAdd(alPHelpSpa,STR0110) //"Filial da Pr้-Tabela de Pre็o"

AAdd(alPHelpEng,STR0110) //"Filial da Pr้-Tabela de Pre็o"

PutHelp("PMBA_FILTAB",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"13"							,;			//X3_ORDEM
"MBA_CODTAB"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
3								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0111					,; 			//X3_TITULO //"Cod.Pre-Tab."
STR0111	   				,;  		//X3_TITSPA //"Cod.Pre-Tab."
STR0111					,;      	//X3_TITENG //"Cod.Pre-Tab."
STR0112,;	   		//X3_DESCRIC //"C๓digo da Pre-Tabela de Pre็o"
STR0112	,;			//X3_DESCSPA //"C๓digo da Pre-Tabela de Pre็o"
STR0112	,;			//X3_DESCENG //"C๓digo da Pre-Tabela de Pre็o"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0113) //"C๓digo da pr้-tabela de pre็o."

AAdd(alPHelpSpa,STR0114) //"C๓digo da pr้-tabela de pre็o"

AAdd(alPHelpEng,STR0114) //"C๓digo da pr้-tabela de pre็o"

PutHelp("PMBA_CODTAB",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"				,;			//X3_ARQUIVO
"14"							,;			//X3_ORDEM
"MBA_FILREG"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial()					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0115				,; 			//X3_TITULO //"Fil.Reg.Desconto"
STR0115				,;  		//X3_TITSPA //"Fil.Reg.Desconto"
STR0115				,;      	//X3_TITENG //"Fil.Reg.Desconto"
STR0116	,;	   		//X3_DESCRIC //"Filial da Regra de Desconto"
STR0116	,;			//X3_DESCSPA //"Filial da Regra de Desconto"
STR0116	,;			//X3_DESCENG //"Filial da Regra de Desconto"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0117) //"Filial da Regra de Desconto."

AAdd(alPHelpSpa,STR0117) //"Filial da Regra de Desconto."

AAdd(alPHelpEng,STR0117) //"Filial da Regra de Desconto."

PutHelp("PMBA_FILREG",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"15"							,;			//X3_ORDEM
"MBA_CODREG"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
6								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0118				,; 			//X3_TITULO //"Cod.Reg.Desconto"
STR0118				,;  		//X3_TITSPA //"Cod.Reg.Desconto"
STR0118				,;      	//X3_TITENG //"Cod.Reg.Desconto"
STR0119	,;	   		//X3_DESCRIC //"C๓digo da Regra de Desconto"
STR0119	,;			//X3_DESCSPA //"C๓digo da Regra de Desconto"
STR0119	,;			//X3_DESCENG //"C๓digo da Regra de Desconto"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0120) //"C๓digo da Regra de Desconto."

AAdd(alPHelpSpa,STR0120) //"C๓digo da Regra de Desconto."

AAdd(alPHelpEng,STR0120) //"C๓digo da Regra de Desconto."

PutHelp("PMBA_CODREG",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"16"							,;			//X3_ORDEM
"MBA_ID"				   		,;			//X3_CAMPO
"C"								,;			//X3_TIPO
20								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0084							,; 			//X3_TITULO //"ID"
STR0084							,;  		//X3_TITSPA //"ID"
STR0084			   	  			,;      	//X3_TITENG //"ID"
STR0085			,;	   		//X3_DESCRIC //"ID do Pacote no Lote"
STR0085			,;			//X3_DESCSPA //"ID do Pacote no Lote"
STR0085			,;			//X3_DESCENG //"ID do Pacote no Lote"
"@!"				   			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"V"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""		 						,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0086) //"ID do Pacote no Lote."

AAdd(alPHelpSpa,STR0086) //"ID do Pacote no Lote."

AAdd(alPHelpEng,STR0086) //"ID do Pacote no Lote."

PutHelp("PMBA_ID",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBA"					,;			//X3_ARQUIVO
"17"							,;			//X3_ORDEM
"MBA_DTPAC"		  			   	,;			//X3_CAMPO
"D"								,;			//X3_TIPO
8								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0121					,; 			//X3_TITULO //"Data do Lote"
STR0121  				,;  		//X3_TITSPA //"Data do Lote"
STR0121					,;      	//X3_TITENG //"Data do Lote"
STR0121					,;	   		//X3_DESCRIC //"Data do Lote"
STR0121					,;			//X3_DESCSPA //"Data do Lote"
STR0121					,;			//X3_DESCENG //"Data do Lote"
""					   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		//X3_PYME

AADD(alPHelpPor,STR0121) //"Data do Lote"

AAdd(alPHelpSpa,STR0121) //"Data do Lote"

AAdd(alPHelpEng,STR0121) //"Data do Lote"

PutHelp("PMBA_DTPAC",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBB"					,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBB_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   			,; 			//X3_TITULO //"Filial"
STR0070						,;  		//X3_TITSPA //"Filial"
STR0070						,;      	//X3_TITENG //"Filial"
STR0071				,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071				,;			//X3_DESCSPA //"Filial do Sistema"
STR0071				,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
""						  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
1								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
""								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"

PutHelp("PMBB_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBB"					,;			//X3_ARQUIVO
"02"							,;			//X3_ORDEM
"MBB_CODIGO"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
7								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0074	   				,; 			//X3_TITULO //"Cod.Evento"
STR0074		   			,;  		//X3_TITSPA //"Cod.Evento"
STR0074					,;      	//X3_TITENG //"Cod.Evento"
STR0075 				,;	   		//X3_DESCRIC //"Codigo do Evento"
STR0075 				,;			//X3_DESCSPA //"Codigo do Evento"
STR0075 				,;			//X3_DESCENG //"Codigo do Evento"
"9999999"					,;			//X3_PICTURE
""			   					,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0076) //"C๓digo do Evento"

AAdd(alPHelpSpa,STR0076) //"C๓digo do Evento"

AAdd(alPHelpEng,STR0076) //"C๓digo do Evento"

PutHelp("PMBB_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBB"					,;			//X3_ARQUIVO
"03"							,;			//X3_ORDEM
"MBB_DESC"   					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
50								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0122						,; 			//X3_TITULO //"Descricao"
STR0122						,;  		//X3_TITSPA //"Descricao"
STR0122						,;      	//X3_TITENG //"Descricao"
STR0123			,;	   		//X3_DESCRIC //"Descricao do Evento"
STR0123			,;			//X3_DESCSPA //"Descricao do Evento"
STR0123			,;			//X3_DESCENG //"Descricao do Evento"
"@!"				   			,;			//X3_PICTURE
""							   	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		//X3_PYME

AADD(alPHelpPor,STR0124) //"Descri็ใo do Evento"

AAdd(alPHelpSpa,STR0124) //"Descri็ใo do Evento"

AAdd(alPHelpEng,STR0124) //"Descri็ใo do Evento"


PutHelp("PMBB_DESC",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBC"				,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBC_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   				,; 			//X3_TITULO //"Filial"
STR0070							,;  		//X3_TITSPA //"Filial"
STR0070							,;      	//X3_TITENG //"Filial"
STR0071							,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071							,;			//X3_DESCSPA //"Filial do Sistema"
STR0071							,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
""						  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
""								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME


AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"


PutHelp("PMBC_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBC" 		,; //X3_ARQUIVO
"02" 					,; //X3_ORDEM
"MBC_BBCOD" 			,; //X3_CAMPO
"C" 					,; //X3_TIPO
7 						,; //X3_TAMANHO
0 						,; //X3_DECIMAL
STR0074 				,; //X3_TITULO //"Cod.Evento"
STR0074 				,; //X3_TITSPA //"Cod.Evento"
STR0074 				,; //X3_TITENG //"Cod.Evento"
STR0075 				,; //X3_DESCRIC //"Codigo do Evento"
STR0075 				,; //X3_DESCSPA //"Codigo do Evento"
STR0075 				,; //X3_DESCENG //"Codigo do Evento"
"9999999" 				,; //X3_PICTURE
"" 						,; //X3_VALID
clUsadoObr 				,; //X3_USADO
"" 						,; //X3_RELACAO
"MBB" 					,; //X3_F3
0 						,; //X3_NIVEL
clReservObr 			,; //X3_RESERV
"" 						,; //X3_CHECK
"" 						,; //X3_TRIGGER
"" 						,; //X3_PROPRI
"S" 					,; //X3_BROWSE
"A" 					,; //X3_VISUAL
"R" 					,; //X3_CONTEXT
"ว" 					,; //X3_OBRIGAT
"" 						,; //X3_VLDUSER
"" 						,; //X3_CBOX
"" 						,; //X3_CBOXSPA
"" 						,; //X3_CBOXENG
"" 						,; //X3_PICTVAR
"" 						,; //X3_WHEN
"" 						,; //X3_INIBRW
"" 						,; //X3_GRPSXG
"" 						,; //X3_FOLDER
"" 						}) //X3_PYME

AADD(alPHelpPor,STR0076) //"C๓digo do Evento"

AAdd(alPHelpSpa,STR0076) //"C๓digo do Evento"

AAdd(alPHelpEng,STR0076) //"C๓digo do Evento"

PutHelp("PMBC_BBCOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBC" ,; //X3_ARQUIVO
"03" 			,; //X3_ORDEM
"MBC_BBDESC" 	,; //X3_CAMPO
"C" 			,; //X3_TIPO
50 				,; //X3_TAMANHO
0 				,; //X3_DECIMAL
STR0125 		,; //X3_TITULO //"Descr.Evento"
STR0125 		,; //X3_TITSPA //"Descr.Evento"
STR0125 		,; //X3_TITENG //"Descr.Evento"
STR0123 		,; //X3_DESCRIC //"Descricao do Evento"
STR0123 		,; //X3_DESCSPA //"Descricao do Evento"
STR0123 		,; //X3_DESCENG //"Descricao do Evento"
"@!" 			,; //X3_PICTURE
"" 				,; //X3_VALID
clUsadoObr 		,; //X3_USADO
"IF(!INCLUI, POSICIONE('MBB',1,XFILIAL('MBB')+MBC->MBC_BBCOD,'MBB_DESC'),'')" ,; //X3_RELACAO *****
"" 				,; //X3_F3
0 				,; //X3_NIVEL
clReservObr 	,; //X3_RESERV
"" 				,; //X3_CHECK
"" 				,; //X3_TRIGGER
"" 				,; //X3_PROPRI
"S" 			,; //X3_BROWSE
"V" 			,; //X3_VISUAL
"V" 			,; //X3_CONTEXT
"" 				,; //X3_OBRIGAT
"" 				,; //X3_VLDUSER
"" 				,; //X3_CBOX
"" 				,; //X3_CBOXSPA
"" 				,; //X3_CBOXENG
"" 	  			,; //X3_PICTVAR
"" 				,; //X3_WHEN
"POSICIONE('MBB',1,XFILIAL('MBB')+MBC->MBC_BBCOD,'MBB_DESC')" ,; //X3_INIBRW
"" 				,; //X3_GRPSXG
"" 				,; //X3_FOLDER
"" 				}) //X3_PYME


AADD(alPHelpPor,STR0124) //"Descri็ใo do Evento"

AAdd(alPHelpSpa,STR0124) //"Descri็ใo do Evento"

AAdd(alPHelpEng,STR0124) //"Descri็ใo do Evento"


PutHelp("PMBC_BBDESC",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBC" 			,; //X3_ARQUIVO
"04" 						,; //X3_ORDEM
"MBC_BDCOD" 				,; //X3_CAMPO
"C" 						,; //X3_TIPO
7 							,; //X3_TAMANHO
0 							,; //X3_DECIMAL
STR0088 					,; //X3_TITULO //"Cod.Acao"
STR0088 					,; //X3_TITSPA //"Cod.Acao"
STR0088 					,; //X3_TITENG //"Cod.Acao"
STR0089 					,; //X3_DESCRIC //"Codigo da Acao"
STR0089 					,; //X3_DESCSPA //"Codigo da Acao"
STR0089 					,; //X3_DESCENG //"Codigo da Acao"
"9999999" 					,; //X3_PICTURE
"" 							,; //X3_VALID
clUsadoObr 					,; //X3_USADO
"" 							,; //X3_RELACAO
"MBD" 						,; //X3_F3
0 							,; //X3_NIVEL
clReservObr 				,; //X3_RESERV
"" 							,; //X3_CHECK
"" 							,; //X3_TRIGGER
"" 							,; //X3_PROPRI
"S" 						,; //X3_BROWSE
"A" 						,; //X3_VISUAL
"R" 						,; //X3_CONTEXT
"ว" 						,; //X3_OBRIGAT
"" 							,; //X3_VLDUSER
"" 							,; //X3_CBOX
"" 							,; //X3_CBOXSPA
"" 							,; //X3_CBOXENG
"" 							,; //X3_PICTVAR
"" 							,; //X3_WHEN
"" 							,; //X3_INIBRW
"" 							,; //X3_GRPSXG
"" 							,; //X3_FOLDER
"" 							}) //X3_PYME


AADD(alPHelpPor,STR0126) //"C๓digo da A็ใo"

AAdd(alPHelpSpa,STR0126) //"C๓digo da A็ใo"

AAdd(alPHelpEng,STR0127) //"C๓digo  da A็ใo"

PutHelp("PMBC_BDCOD",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBC" 		,; //X3_ARQUIVO
"05" 					,; //X3_ORDEM
"MBC_BDDESC" 			,; //X3_CAMPO
"C" 					,; //X3_TIPO
50 						,; //X3_TAMANHO
0 						,; //X3_DECIMAL
STR0128 				,; //X3_TITULO //"Descr.Acao"
STR0128 				,; //X3_TITSPA //"Descr.Acao"
STR0128 				,; //X3_TITENG //"Descr.Acao"
STR0129 				,; //X3_DESCRIC //"Descricao da A็ใo"
STR0129 				,; //X3_DESCSPA //"Descricao da A็ใo"
STR0129 				,; //X3_DESCENG //"Descricao da A็ใo"
"@!" 					,; //X3_PICTURE
"" 						,; //X3_VALID
clUsadoObr 				,; //X3_USADO
"IF(!INCLUI, POSICIONE('MBD',1,XFILIAL('MBD')+MBC->MBC_BDCOD,'MBD_DESC'),'')" ,; //X3_RELACAO ******
"" 						,; //X3_F3
0 						,; //X3_NIVEL
clReservObr 			,; //X3_RESERV
"" 						,; //X3_CHECK
"" 						,; //X3_TRIGGER
"" 						,; //X3_PROPRI
"S" 					,; //X3_BROWSE
"V" 					,; //X3_VISUAL
"V" 					,; //X3_CONTEXT
"" 						,; //X3_OBRIGAT
"" 						,; //X3_VLDUSER
"" 						,; //X3_CBOX
"" 						,; //X3_CBOXSPA
"" 						,; //X3_CBOXENG
"" 						,; //X3_PICTVAR
"" 						,; //X3_WHEN
"POSICIONE('MBD',1,XFILIAL('MBD')+MBC->MBC_BDCOD,'MBD_DESC')" ,; //X3_INIBRW
"" 						,; //X3_GRPSXG
"" 						,; //X3_FOLDER
"" 						}) //X3_PYME

AADD(alPHelpPor,STR0130) //"Descri็ใo da A็ใo"

AAdd(alPHelpSpa,STR0130) //"Descri็ใo da A็ใo"

AAdd(alPHelpEng,STR0130) //"Descri็ใo da A็ใo"

PutHelp("PMBC_BDDESC",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBD"				,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBD_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   				,; 			//X3_TITULO //"Filial"
STR0070							,;  		//X3_TITSPA //"Filial"
STR0070							,;      	//X3_TITENG //"Filial"
STR0071							,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071							,;			//X3_DESCSPA //"Filial do Sistema"
STR0071			   				,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
""						  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
1								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
""								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"

PutHelp("PMBD_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBD"				,;			//X3_ARQUIVO
"02"						 	,;			//X3_ORDEM
"MBD_CODIGO"				 	,;			//X3_CAMPO
"C"							 	,;			//X3_TIPO
7							 	,;			//X3_TAMANHO
0							 	,;			//X3_DECIMAL
STR0088   			   			,; 	   		//X3_TITULO //"Cod.Acao"
STR0088							,;  		//X3_TITSPA //"Cod.Acao"
STR0088				   			,;      	//X3_TITENG //"Cod.Acao"
STR0089							,;	   		//X3_DESCRIC //"Codigo da Acao"
STR0089			   				,;			//X3_DESCSPA //"Codigo da Acao"
STR0089			   				,;			//X3_DESCENG //"Codigo da Acao"
"9999999"		   	  			,;			//X3_PICTURE
""						  		,;			//X3_VALID
clUsadoObr					 	,;			//X3_USADO
"" 								,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""						   		,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0126) //"C๓digo da A็ใo"

AAdd(alPHelpSpa,STR0126) //"C๓digo da A็ใo"

AAdd(alPHelpEng,STR0126) //"C๓digo da A็ใo"

PutHelp("PMBD_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBD"				,;			//X3_ARQUIVO
"03"							,;			//X3_ORDEM
"MBD_DESC"					   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
50								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0122					  		,; 			//X3_TITULO //"Descricao"
STR0122					 		,;  		//X3_TITSPA //"Descricao"
STR0122					 		,;      	//X3_TITENG //"Descricao"
STR0129			   				,;	   		//X3_DESCRIC //"Descricao da A็ใo"
STR0129			  				,;			//X3_DESCSPA //"Descricao da A็ใo"
STR0129			  				,;			//X3_DESCENG //"Descricao da A็ใo"
"@!"							,;			//X3_PICTURE
""						  		,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0130) //"Descri็ใo da A็ใo"
AAdd(alPHelpSpa,STR0130) //"Descri็ใo da A็ใo"
AAdd(alPHelpEng,STR0130) //"Descri็ใo da A็ใo"

PutHelp("PMBD_DESC",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBE"				,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBE_FILIAL"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070			   		 		,; 			//X3_TITULO //"Filial"
STR0070					 		,;  		//X3_TITSPA //"Filial"
STR0070					 		,;      	//X3_TITENG //"Filial"
STR0071			  				,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071			 				,;			//X3_DESCSPA //"Filial do Sistema"
STR0071			 				,;			//X3_DESCENG //"Filial do Sistema"
"@!"							,;			//X3_PICTURE
""								,;			//X3_VALID
clUsadoOpc				  		,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
1								,;			//X3_NIVEL
""				   	   			,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"S"								,;      	//X3_BROWSE
""								,;			//X3_VISUAL
""								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0071) //"Filial do Sistema"

AAdd(alPHelpSpa,STR0071) //"Filial do Sistema"

AAdd(alPHelpEng,STR0071) //"Filial do Sistema"

PutHelp("PMBE_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}

aAdd(alSX3,{"MBE"				,;			//X3_ARQUIVO
"02"							,;			//X3_ORDEM
"MBE_CODIGO"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
18								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0072   			 			,; 			//X3_TITULO //"Num.Lote"
STR0072			  				,;  		//X3_TITSPA //"Num.Lote"
STR0072		   					,;      	//X3_TITENG //"Num.Lote"
STR0073			 				,;	   		//X3_DESCRIC //"Numero do lote"
STR0073							,;			//X3_DESCSPA //"Numero do lote"
STR0073							,;			//X3_DESCENG //"Numero do lote"
"999999999999999999"			,;			//X3_PICTURE
""								,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"S"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""      						,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0131) //"C๓digo que identifica o numero"
AADD(alPHelpPor,STR0132) //"do lote."

AAdd(alPHelpSpa,STR0131) //"C๓digo que identifica o numero"
AAdd(alPHelpSpa,STR0132) //"do lote."

AAdd(alPHelpEng,STR0131) //"C๓digo que identifica o numero"
AAdd(alPHelpEng,STR0132) //"do lote."

PutHelp("PMBE_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor := {}
alPHelpEng := {}
alPHelpSpa := {}

aAdd(alSX3,{"MBE"				,;			//X3_ARQUIVO
"03"							,;			//X3_ORDEM
"MBE_DATA"						,;			//X3_CAMPO
"D"								,;			//X3_TIPO
8								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0077			   				,; 			//X3_TITULO //"Data"
STR0077							,;  		//X3_TITSPA //"Data"
STR0077							,;      	//X3_TITENG //"Data"
STR0121 			   			,;	   		//X3_DESCRIC //"Data do lote"
STR0121 			  			,;			//X3_DESCSPA //"Data do lote"
STR0121							,;			//X3_DESCENG //"Data do lote"
""								,;			//X3_PICTURE
""			   					,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"S"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})  		//X3_PYME

AADD(alPHelpPor,STR0133) //"Data de vigencia inicial "
AADD(alPHelpPor,STR0132) //"do lote."

AAdd(alPHelpSpa,STR0133) //"Data de vigencia inicial "
AAdd(alPHelpSpa,STR0132) //"do lote."

AAdd(alPHelpEng,STR0133) //"Data de vigencia inicial "
AAdd(alPHelpEng,STR0132) //"do lote."

PutHelp("PMBE_DATA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor := {}
alPHelpEng := {}
alPHelpSpa := {}

aAdd(alSX3,{"MBE"				,;			//X3_ARQUIVO
"04"							,;			//X3_ORDEM
"MBE_STATUS"					,;			//X3_CAMPO
"C"								,;			//X3_TIPO
1								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0080		   					,; 			//X3_TITULO //"Status"
STR0080							,;  		//X3_TITSPA //"Status"
STR0080							,;      	//X3_TITENG //"Status"
STR0134							,;	   		//X3_DESCRIC //"Status do lote"
STR0134 		   				,;			//X3_DESCSPA //"Status do lote"
STR0134 		   				,;			//X3_DESCENG //"Status do lote"
"@!"							,;			//X3_PICTURE
""			   					,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr				   		,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
STR0135							,;      	//X3_CBOX //"1=Lote Aberto;2=Aberto/Imp.Antecip.;3=Liberado;4=Executado;5=Falhou"
STR0135							,;      	//X3_CBOXSPA //"1=Lote Aberto;2=Aberto/Imp.Antecip.;3=Liberado;4=Executado;5=Falhou"
STR0135							,;		    //X3_CBOXENG //"1=Lote Aberto;2=Aberto/Imp.Antecip.;3=Liberado;4=Executado;5=Falhou"
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})		    //X3_PYME

AADD(alPHelpPor,STR0134) //"Status do lote"

AAdd(alPHelpSpa,STR0134) //"Status do lote"

AAdd(alPHelpEng,STR0134) //"Status do lote"

PutHelp("PMBE_STATUS",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"01"							,;			//X3_ORDEM
"MBG_FILIAL"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFilial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0070							,; 			//X3_TITULO //"Filial"
STR0070							,;  		//X3_TITSPA //"Filial"
STR0070							,;      	//X3_TITENG //"Filial"
STR0071							,;	   		//X3_DESCRIC //"Filial do Sistema"
STR0071							,;			//X3_DESCSPA //"Filial do Sistema"
STR0071							,;			//X3_DESCENG //"Filial do Sistema"
"@!"				   	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0136) //"Filial do Sistema."

AAdd(alPHelpSpa,STR0136) //"Filial do Sistema."

AAdd(alPHelpEng,STR0136) //"Filial do Sistema."

PutHelp("PMBG_FILIAL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"02"							,;			//X3_ORDEM
"MBG_CODIGO"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
18								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0072							,; 			//X3_TITULO //"Num.Lote"
STR0072							,;  		//X3_TITSPA //"Num.Lote"
STR0072							,;      	//X3_TITENG //"Num.Lote"
STR0073							,;	   		//X3_DESCRIC //"Numero do Lote"
STR0073							,;			//X3_DESCSPA //"Numero do Lote"
STR0073							,;			//X3_DESCENG //"Numero do Lote"
"999999999999999999"	 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0137) //"N๚mero do Lote."

AAdd(alPHelpSpa,STR0137) //"N๚mero do Lote."

AAdd(alPHelpEng,STR0137) //"N๚mero do Lote."

PutHelp("PMBG_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}



aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"03"							,;			//X3_ORDEM
"MBG_CODPRO"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
TamSX3("B1_COD")[1]				,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0094							,; 			//X3_TITULO //"Cod.Produto"
STR0094		  					,;  		//X3_TITSPA //"Cod.Produto"
STR0094		  					,;      	//X3_TITENG //"Cod.Produto"
STR0095							,;	   		//X3_DESCRIC //"Codigo do Produto"
STR0095							,;			//X3_DESCSPA //"Codigo do Produto"
STR0095							,;			//X3_DESCENG //"Codigo do Produto"
"@!"					 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"030"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0138) //"C๓digo do Produto."

AAdd(alPHelpSpa,STR0138) //"C๓digo do Produto."

AAdd(alPHelpEng,STR0138) //"C๓digo do Produto."

PutHelp("PMBG_CODPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"04"							,;			//X3_ORDEM
"MBG_FILPRO"				   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
FWSizeFIlial() 					,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0139							,; 			//X3_TITULO //"Fil.Prod."
STR0139				   			,;  		//X3_TITSPA //"Fil.Prod."
STR0139				 			,;      	//X3_TITENG //"Fil.Prod."
STR0098			  				,;	   		//X3_DESCRIC //"Filial do Produto"
STR0098		   					,;			//X3_DESCSPA //"Filial do Produto"
STR0098							,;			//X3_DESCENG //"Filial do Produto"
"@!"					 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
"033"							,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0140) //"Filial do Produto."

AAdd(alPHelpSpa,STR0140) //"Filial do Produto."

AAdd(alPHelpEng,STR0140) //"Filial do Produto."

PutHelp("PMBG_FILPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"05"							,;			//X3_ORDEM
"MBG_TIPO"					   	,;			//X3_CAMPO
"C"								,;			//X3_TIPO
1								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0141							,; 			//X3_TITULO //"Tipo"
STR0141							,;  		//X3_TITSPA //"Tipo"
STR0141			  				,;      	//X3_TITENG //"Tipo"
STR0142							,;	   		//X3_DESCRIC //"Tipo de Impressใo"
STR0142		   					,;			//X3_DESCSPA //"Tipo de Impressใo"
STR0142							,;			//X3_DESCENG //"Tipo de Impressใo"
"@!"					 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
STR0143							,; 	//X3_CBOX //"A=Antecipado;N=Normal;J=Normal via Job"
STR0143							,; 	//X3_CBOXSPA //"A=Antecipado;N=Normal;J=Normal via Job"
STR0143							,;	//X3_CBOXENG //"A=Antecipado;N=Normal;J=Normal via Job"
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0144) //"Indica se a solicita็ใo de impressใo por lote "
AADD(alPHelpPor,STR0145) //"foi de forma antecipada ou nใo (A-Antecipado; N-Normal; J-Normal via Job)."

AAdd(alPHelpSpa,STR0144) //"Indica se a solicita็ใo de impressใo por lote "
AAdd(alPHelpSpa,STR0145) //"foi de forma antecipada ou nใo (A-Antecipado; N-Normal; J-Normal via Job)."

AAdd(alPHelpEng,STR0144) //"Indica se a solicita็ใo de impressใo por lote "
AAdd(alPHelpEng,STR0145) //"foi de forma antecipada ou nใo (A-Antecipado; N-Normal; J-Normal via Job)."

PutHelp("PMBG_TIPO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"06"							,;			//X3_ORDEM
"MBG_VLRDE"					   	,;			//X3_CAMPO
"N"								,;			//X3_TIPO
9								,;			//X3_TAMANHO
2								,;			//X3_DECIMAL
STR0146							,; 			//X3_TITULO //"Valor de"
STR0146							,;  		//X3_TITSPA //"Valor de"
STR0146							,;      	//X3_TITENG //"Valor de"
STR0146							,;	   		//X3_DESCRIC //"Valor de"
STR0146							,;			//X3_DESCSPA //"Valor de"
STR0146							,;			//X3_DESCENG //"Valor de"
"@E 999,999.99"			 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0147) //"Valor do produto da pr้-tabela (Publica็ใo) "
AADD(alPHelpPor,STR0148) //"respeitando a data de vig๊ncia e filial."

AAdd(alPHelpSpa,STR0147) //"Valor do produto da pr้-tabela (Publica็ใo) "
AAdd(alPHelpSpa,STR0148) //"respeitando a data de vig๊ncia e filial."

AAdd(alPHelpEng,STR0147) //"Valor do produto da pr้-tabela (Publica็ใo) "
AAdd(alPHelpEng,STR0148) //"respeitando a data de vig๊ncia e filial."

PutHelp("PMBG_VLRDE",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"07"							,;			//X3_ORDEM
"MBG_VLRPOR"				   	,;			//X3_CAMPO
"N"								,;			//X3_TIPO
9								,;			//X3_TAMANHO
2								,;			//X3_DECIMAL
STR0149					  		,; 			//X3_TITULO //"Valor por"
STR0149				   			,;  		//X3_TITSPA //"Valor por"
STR0149				 			,;      	//X3_TITENG //"Valor por"
STR0149				   			,;	   		//X3_DESCRIC //"Valor por"
STR0149				   			,;			//X3_DESCSPA //"Valor por"
STR0149				   			,;			//X3_DESCENG //"Valor por"
"@E 999,999.99"			 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0150) //"Valor do produto atual (Pr้-Tabela), considerando "
AADD(alPHelpPor,STR0151) //"regra de desconto por item."

AAdd(alPHelpSpa,STR0150) //"Valor do produto atual (Pr้-Tabela), considerando "
AAdd(alPHelpSpa,STR0151) //"regra de desconto por item."

AAdd(alPHelpEng,STR0152) //"Valor do produto da pr้-tabela (M๓dulo Precifica็ใo) "
AAdd(alPHelpEng,STR0151) //"regra de desconto por item."

PutHelp("PMBG_VLRPOR",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"08"							,;			//X3_ORDEM
"MBG_DTVIG"		  			   	,;			//X3_CAMPO
"D"								,;			//X3_TIPO
8								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0077							,; 			//X3_TITULO //"Data"
STR0077							,;  		//X3_TITSPA //"Data"
STR0077							,;      	//X3_TITENG //"Data"
STR0153							,;	   		//X3_DESCRIC //"Data de Vig๊ncia"
STR0153							,;			//X3_DESCSPA //"Data de Vig๊ncia"
STR0153							,;			//X3_DESCENG //"Data de Vig๊ncia"
""						 		,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
"ว"								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
""								,;      	//X3_CBOX
""								,;      	//X3_CBOXSPA
""								,;			//X3_CBOXENG
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0154) //"Data de vig๊ncia do lote "
AADD(alPHelpPor,STR0155) //"(conte๚do do campo MBE_DATA)."

AAdd(alPHelpSpa,STR0154) //"Data de vig๊ncia do lote "
AAdd(alPHelpSpa,STR0155) //"(conte๚do do campo MBE_DATA)."

AAdd(alPHelpEng,STR0154) //"Data de vig๊ncia do lote "
AAdd(alPHelpEng,STR0155) //"(conte๚do do campo MBE_DATA)."

PutHelp("PMBG_DTVIG",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}



aAdd(alSX3,{"MBG"				,;			//X3_ARQUIVO
"09"							,;			//X3_ORDEM
"MBG_STATUS"				   	,;			//X3_CAMPO
"N"								,;			//X3_TIPO
1								,;			//X3_TAMANHO
0								,;			//X3_DECIMAL
STR0080							,; 			//X3_TITULO //"Status"
STR0080							,;  		//X3_TITSPA //"Status"
STR0080		  					,;      	//X3_TITENG //"Status"
STR0156		  					,;	   		//X3_DESCRIC //"Status de Impressใo"
STR0156							,;			//X3_DESCSPA //"Status de Impressใo"
STR0156							,;			//X3_DESCENG //"Status de Impressใo"
"9"					 			,;			//X3_PICTURE
""			  				 	,;			//X3_VALID
clUsadoObr						,;			//X3_USADO
""							    ,;			//X3_RELACAO
""								,;			//X3_F3
0								,;			//X3_NIVEL
clReservObr						,;			//X3_RESERV
""								,;			//X3_CHECK
""								,;      	//X3_TRIGGER
""								,;      	//X3_PROPRI
"N"								,;      	//X3_BROWSE
"A"								,;			//X3_VISUAL
"R"								,;      	//X3_CONTEXT
""								,;      	//X3_OBRIGAT
""								,;			//X3_VLDUSER
STR0157				   			,;      	//X3_CBOX //"1=Sim;2=Nใo"
STR0157				  			,;      	//X3_CBOXSPA //"1=Sim;2=Nใo"
STR0157				  			,;			//X3_CBOXENG //"1=Sim;2=Nใo"
""								,;      	//X3_PICTVAR
""								,;			//X3_WHEN
""								,;      	//X3_INIBRW
""								,;      	//X3_GRPSXG
""								,;      	//X3_FOLDER
""								})			//X3_PYME

AADD(alPHelpPor,STR0158) //"Define se a etiqueta jแ foi impressa (1-Sim; 2-Nใo)."

AAdd(alPHelpSpa,STR0158) //"Define se a etiqueta jแ foi impressa (1-Sim; 2-Nใo)."

AAdd(alPHelpEng,STR0158) //"Define se a etiqueta jแ foi impressa (1-Sim; 2-Nใo)."

PutHelp("PMBG_STATUS",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

alPHelpPor	 := {}
alPHelpEng	 := {}
alPHelpSpa	 := {}


SX3->(DbSetOrder(2))
For nlI := 1 To Len(alSX3)
	If !Empty(alSX3[nlI][1])
		If !dbSeek(Padr(alSX3[nlI,3],10),.F.)
			llSX3	:= .T.
			If !(alSX3[nlI,1]$cAlias)
				cAlias += alSX3[nlI,1]+"/"
				if aScan(alArqUpd, alSX3[nlI,1] ) == 0
					aAdd(alArqUpd,alSX3[nlI,1])
				endif
			EndIf
			RecLock("SX3",.T.)
			For nlJ :=1 To Len(alSX3[nlI])
				If FieldPos(alEstrut[nlJ])>0 .AND. alSX3[nlI,nlJ] != NIL
					FieldPut(FieldPos(alEstrut[nlJ]),alSX3[nlI,nlJ])
				EndIf
			Next nlJ
			MsUnLock()
		Endif
	EndIf
Next nlI

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSIX()  	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Indice(SIX)			   						 	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSIX()
Local alSix      := {}		//Array que armazenara os ํndices
Local alEstrut   := {}		//Array com a estrutura da tabela SiX
Local alArqUpd	 := {}
Local nlI        := 0 		//Contador para laco
Local nlJ        := 0 		//Contador para laco
Local clAlias    := ''		//Alias para tabelas
Local llDelInd	 := .F.
Local llSix      := .F.   	//Verifica se houve atualizacao

alEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
"NICKNAME","SHOWPESQ"}

aAdd(alSix,{"MB9"											,;  	//INDICE
"1"												,;  	//ORDEM
"MB9_FILIAL+MB9_BECOD+MB9_BBCOD+DTOS(MB9_DATA)"	,;		//CHAVE
STR0159						,;  	//DESCRICAO //"Num.Lote+Cod.Evento+Data"
STR0159						,; 		//DESCSPA //"Num.Lote+Cod.Evento+Data"
STR0159						,; 		//DESCENG //"Num.Lote+Cod.Evento+Data"
"S"								   				,; 		//PROPRI
""												,;  	//F3
""												,;  	//NICKNAME
"S"												}) 	    //SHOWPESQ

aAdd(alSix,{"MB9"								,;  	//INDICE
"2"									,;  	//ORDEM
"MB9_FILIAL+MB9_BECOD+MB9_ID"		,;		//CHAVE
STR0160						,;  	//DESCRICAO //"Num.Lote+ID"
STR0160						,; 		//DESCSPA //"Num.Lote+ID"
STR0160						,; 		//DESCENG //"Num.Lote+ID"
"S"								   	,; 		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 	    //SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"1"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BECOD+MBA_BBCOD+MBA_BDCOD+MBA_CODIGO" ,;	//CHAVE
STR0161		      ,;  	//DESCRICAO //"Num.Lote+Cod.Evento+Cod.A็ใo+Cod.Detalhe"
STR0161			  ,;	//DESCSPA //"Num.Lote+Cod.Evento+Cod.A็ใo+Cod.Detalhe"
STR0161			  ,;	//DESCENG //"Num.Lote+Cod.Evento+Cod.A็ใo+Cod.Detalhe"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"2"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BECOD+MBA_ID+MBA_BDCOD" 			  ,;	//CHAVE
STR0162		     					  ,;  	//DESCRICAO //"Num.Lote+ID+Cod.A็ใo"
STR0162		     					  ,;	//DESCSPA //"Num.Lote+ID+Cod.A็ใo"
STR0162		     					  ,;	//DESCENG //"Num.Lote+ID+Cod.A็ใo"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"3"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BDCOD+MBA_STATUS" 					  ,;	//CHAVE
STR0163								      ,;  	//DESCRICAO //"Cod.Acao+Status"
STR0163								      ,;	//DESCSPA //"Cod.Acao+Status"
STR0163								      ,;	//DESCENG //"Cod.Acao+Status"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"4"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BECOD+MBA_BBCOD+MBA_FILPRO+MBA_CODPRO",;	//CHAVE
STR0164 		  ,;  	//DESCRICAO //"Num.Lote+Cod.Evento+Filial Prod.+Cod.Produto"
STR0164		  ,;	//DESCSPA //"Num.Lote+Cod.Evento+Filial Prod.+Cod.Produto"
STR0164		  ,;	//DESCENG //"Num.Lote+Cod.Evento+Filial Prod.+Cod.Produto"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"5"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BECOD+MBA_BBCOD+MBA_FILTAB+MBA_CODTAB",;	//CHAVE
STR0165		  ,;  	//DESCRICAO //"Num.Lote+Cod.Evento+Filial Pre-T+Cod.Pre-Tab."
STR0165		  ,;	//DESCSPA //"Num.Lote+Cod.Evento+Filial Pre-T+Cod.Pre-Tab."
STR0165		  ,;	//DESCENG //"Num.Lote+Cod.Evento+Filial Pre-T+Cod.Pre-Tab."
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"6"													  ,;  	//ORDEM
"MBA_FILIAL+MBA_BECOD+MBA_BBCOD+MBA_FILREG+MBA_CODREG",;	//CHAVE
STR0166		  ,;  	//DESCRICAO //"Num.Lote+Cod.Evento+Fil.Reg.Desc+Cod.Reg.Desc"
STR0166		  ,;	//DESCSPA //"Num.Lote+Cod.Evento+Fil.Reg.Desc+Cod.Reg.Desc"
STR0166		  ,;	//DESCENG //"Num.Lote+Cod.Evento+Fil.Reg.Desc+Cod.Reg.Desc"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"7"													  ,;  	//ORDEM
"MBA_FILIAL+DTOS(MBA_DTPAC)+MBA_FILTAB+MBA_CODTAB"	  ,;	//CHAVE
STR0167			  ,;  	//DESCRICAO //"Data do Lote+Filial Pre-T+Cod.Pre-Tab."
STR0167			  ,;	//DESCSPA //"Data do Lote+Filial Pre-T+Cod.Pre-Tab."
STR0167			  ,;	//DESCENG //"Data do Lote+Filial Pre-T+Cod.Pre-Tab."
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"8"													  ,;  	//ORDEM
"MBA_FILIAL+DTOS(MBA_DTPAC)+MBA_FILPRO+MBA_CODPRO "	  ,;	//CHAVE
STR0168				  ,;  	//DESCRICAO //"Data do Lote+Filial Prod.+Cod.Produto"
STR0168				  ,;	//DESCSPA //"Data do Lote+Filial Prod.+Cod.Produto"
STR0168				  ,;	//DESCENG //"Data do Lote+Filial Prod.+Cod.Produto"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ

aAdd(alSix,{"MBA"									 			  ,;  	//INDICE
"9"													  ,;  	//ORDEM
"MBA_FILIAL+DTOS(MBA_DTPAC)+MBA_FILREG+MBA_CODREG"	  ,;	//CHAVE
STR0169			  ,;  	//DESCRICAO //"Data do Lote+Fil.Reg.Desc+Cod.Reg.Desc"
STR0169			  ,;	//DESCSPA //"Data do Lote+Fil.Reg.Desc+Cod.Reg.Desc"
STR0169			  ,;	//DESCENG //"Data do Lote+Fil.Reg.Desc+Cod.Reg.Desc"
"S"										 			  ,;	//PROPRI
""										 			  ,;  	//F3
""										 			  ,;  	//NICKNAME
"S"										 			  }) 	//SHOWPESQ


aAdd(alSix,{"MBB"								,;  	//INDICE
"1"									,;  	//ORDEM
"MBB_FILIAL+MBB_CODIGO"				,;		//CHAVE
STR0074						,;  	//DESCRICAO //"Cod.Evento"
STR0074						,; 		//DESCSPA //"Cod.Evento"
STR0074						,; 		//DESCENG //"Cod.Evento"
"S"									,; 		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ

aAdd(alSix,{"MBC"								,;  	//INDICE
"1"									,;  	//ORDEM
"MBC_FILIAL+MBC_BBCOD+MBC_BDCOD"	,;		//CHAVE
STR0170 				,;  	//DESCRICAO //"Cod.Evento+Cod.Acao"
STR0170 				,;		//DESCSPA //"Cod.Evento+Cod.Acao"
STR0170		 		,;		//DESCENG //"Cod.Evento+Cod.Acao"
"S"									,;		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ

aAdd(alSix,{"MBD"								,;  	//INDICE
"1"									,;  	//ORDEM
"MBD_FILIAL+MBD_CODIGO"				,;		//CHAVE
STR0088 							,;  	//DESCRICAO //"Cod.Acao"
STR0088 						 	,;		//DESCSPA //"Cod.Acao"
STR0088		 				 	,;		//DESCENG //"Cod.Acao"
"S"									,;		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ

aAdd(alSix,{"MBE"								,;  	//INDICE
"1"									,;  	//ORDEM
"MBE_FILIAL+MBE_CODIGO"				,;		//CHAVE
STR0072				 			,;  	//DESCRICAO //"Num.Lote"
STR0072				 			,; 		//DESCSPA //"Num.Lote"
STR0072				 			,; 		//DESCENG //"Num.Lote"
"S"									,; 		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ

aAdd(alSix,{"MBE"								,;  	//INDICE
"2"									,;  	//ORDEM
"MBE_FILIAL+DTOS(MBE_DATA)"			,;		//CHAVE
STR0077					 			,;  	//DESCRICAO //"Data"
STR0077					 			,; 		//DESCSPA //"Data"
STR0077					 			,; 		//DESCENG //"Data"
"S"									,; 		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ

aAdd(alSix,{"MBG"									 			  					 ,;  	//INDICE
"1"													  					 ,; 	//ORDEM
"MBG_FILIAL+MBG_CODIGO+DTOS(MBG_DTVIG)+MBG_FILPRO+MBG_CODPRO" 			,;		//CHAVE
STR0171       					 ,; 	//DESCRICAO //"Num.Lote+Data+Filial Prod.+Cod.Produto"
STR0171		  					 ,;		//DESCSPA //"Num.Lote+Data+Filial Prod.+Cod.Produto"
STR0171		  					 ,;		//DESCENG //"Num.Lote+Data+Filial Prod.+Cod.Produto"
"S"										 			  					 ,;		//PROPRI
""										 			  					 ,; 	//F3
""										 			  					 ,; 	//NICKNAME
"S"										 			  					 })		//SHOWPESQ

aAdd(alSix,{"SAY"								,;  	//INDICE
"2"									,;  	//ORDEM
"AY_FILIAL+AY_PRODUTO"				,;		//CHAVE
"FILIAL+PRODUTO"					,;  	//DESCRICAO //"Num.Lote"
"FILIAL+PRODUTO"					,; 		//DESCSPA //"Num.Lote"
"FILIAL+PRODUTO"					,; 		//DESCENG //"Num.Lote"
"S"									,; 		//PROPRI
""									,;  	//F3
""									,;  	//NICKNAME
"S"									}) 		//SHOWPESQ


dbSelectArea("SIX")
SIX->(DbSetOrder(1))

For nlI := 1 To Len(alSix)
	If !Empty(alSix[nlI,1])
		If !MsSeek(alSix[nlI,1]+alSix[nlI,2])
			RecLock("SIX",.T.)
			llDelInd := .F.
		Else
			RecLock("SIX",.F.)
			llDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(alSix[nlI,3]))
			if aScan(alArqUpd, alSix[nlI,1]) == 0
				aAdd(alArqUpd,alSix[nlI,1])
			endif
			
			llSix := .T.
			If !(alSix[nlI,1]$clAlias)
				clAlias += alSix[nlI,1]+"/"
			EndIf
			For nlJ:=1 To Len(alSix[nlI])
				If FieldPos(alEstrut[nlJ])>0
					FieldPut(FieldPos(alEstrut[nlJ]),alSix[nlI,nlJ])
				EndIf
			Next j
			MsUnLock()
			If llDelInd
				TcInternal(60,RetSqlName(alSix[nlI,1]) + "|" + RetSqlName(alSix[nlI,1]) + alSix[nlI,2]) //Exclui sem precisar baixar o TOP
			Endif
		EndIf
	EndIf
Next nlI

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAtuSXB()	     บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Consulta(SXB)				                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSXB()
Local llSXB      := .F.                     //Verifica se houve atualizacao
Local alSXB      := {}						//Array que armazenara os indices
Local alEstrut   := {}				        //Array com a estrutura da tabela SXB
Local nlI        := 0 						//Contador para laco
Local nlJ        := 0 						//Contador para laco

alEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}

aAdd(alSXB,{"MBE"				   				,;    		//XB_ALIAS
"1"					   				,;         	//XB_TIPO
"01"				   				,;          //XB_SEQ
"DB"				   				,;	     	//XB_COLUNA
STR0172  				,;	  	  	//XB_DESCRI //"Lotes Painel Gestao"
STR0172  				,;	  	  	//XB_DESCSPA //"Lotes Painel Gestao"
STR0172  				,;       	//XB_DESCENG //"Lotes Painel Gestao"
"MBE" 								,;          //XB_CONTEM
""						   			})	  		//XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"2"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0173	   				,;	  	  	//XB_DESCRI //"Filial+Num.Lote"
STR0173	   				,;	  	  	//XB_DESCSPA //"Filial+Num.Lote"
STR0173	   				,;       	//XB_DESCENG //"Filial+Num.Lote"
"" 									,;          //XB_CONTEM
""						   			})	    	//XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"2"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
"02"				   				,;	     	//XB_COLUNA
STR0174						,;	  	  	//XB_DESCRI //"Filial+Data"
STR0174						,;	  	  	//XB_DESCSPA //"Filial+Data"
STR0174		   				,;       	//XB_DESCENG //"Filial+Data"
"" 									,;          //XB_CONTEM
""						   			})	    	//XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0070							,;	  	  	//XB_DESCRI //"Filial"
STR0070                            ,;	  	  	//XB_DESCSPA //"Filial"
STR0070                       	    ,;       	//XB_DESCENG //"Filial"
"MBE_FILIAL"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"02"				   				,;	     	//XB_COLUNA
STR0072             	          	,;	  	  	//XB_DESCRI //"Num.Lote"
STR0072             	            ,;	  	  	//XB_DESCSPA //"Num.Lote"
STR0072             	            ,;       	//XB_DESCENG //"Num.Lote"
"MBE_CODIGO"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"03"				   				,;	     	//XB_COLUNA
STR0077             		          	,;	  	  	//XB_DESCRI //"Data"
STR0077          	   	            ,;	  	  	//XB_DESCSPA //"Data"
STR0077      	       	            ,;       	//XB_DESCENG //"Data"
"MBE_DATA"		  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"04"				   				,;	     	//XB_COLUNA
STR0080           		          	,;	  	  	//XB_DESCRI //"Status"
STR0080          	   	            ,;	  	  	//XB_DESCSPA //"Status"
STR0080      	       	            ,;       	//XB_DESCENG //"Status"
"MBE_STATUS"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM


aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0070							,;	  	  	//XB_DESCRI //"Filial"
STR0070                            ,;	  	  	//XB_DESCSPA //"Filial"
STR0070                       	    ,;       	//XB_DESCENG //"Filial"
"MBE_FILIAL"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
"02"				   				,;	     	//XB_COLUNA
STR0072             	          	,;	  	  	//XB_DESCRI //"Num.Lote"
STR0072             	            ,;	  	  	//XB_DESCSPA //"Num.Lote"
STR0072             	            ,;       	//XB_DESCENG //"Num.Lote"
"MBE_CODIGO"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
"03"				   				,;	     	//XB_COLUNA
STR0077             		          	,;	  	  	//XB_DESCRI //"Data"
STR0077          	   	            ,;	  	  	//XB_DESCSPA //"Data"
STR0077      	       	            ,;       	//XB_DESCENG //"Data"
"MBE_DATA"		  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
"04"				   				,;	     	//XB_COLUNA
STR0080           		          	,;	  	  	//XB_DESCRI //"Status"
STR0080          	   	            ,;	  	  	//XB_DESCSPA //"Status"
STR0080      	       	            ,;       	//XB_DESCENG //"Status"
"MBE_STATUS"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBE"								,;    		//XB_ALIAS
"5"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
""				   			   		,;	     	//XB_COLUNA
""      	             		    ,;	  	  	//XB_DESCRI
""		                       		,;	  	  	//XB_DESCSPA
""          			         	,;       	//XB_DESCENG
"MBE->MBE_CODIGO"	  				,;          //XB_CONTEM
""					   				})	   		//XB_WCONTEM


aAdd(alSXB,{"MBB"				   				,;    		//XB_ALIAS
"1"					   				,;         	//XB_TIPO
"01"				   				,;          //XB_SEQ
"DB"				   				,;	     	//XB_COLUNA
STR0175 				,;	  	  	//XB_DESCRI //"Pacote Painel Gestao"
STR0175 				,;	  	  	//XB_DESCSPA //"Pacote Painel Gestao"
STR0175 				,;       	//XB_DESCENG //"Pacote Painel Gestao"
"MBB" 								,;          //XB_CONTEM
""						   			})	  		//XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"2"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0176	   				,;	  	  	//XB_DESCRI //"Filial+Cod.Evento"
STR0176	   				,;	  	  	//XB_DESCSPA //"Filial+Cod.Evento"
STR0176	   				,;       	//XB_DESCENG //"Filial+Cod.Evento"
"" 									,;          //XB_CONTEM
""						   			})	    	//XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0070							,;	  	  	//XB_DESCRI //"Filial"
STR0070                            ,;	  	  	//XB_DESCSPA //"Filial"
STR0070                       	    ,;       	//XB_DESCENG //"Filial"
"MBB_FILIAL"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"02"				   				,;	     	//XB_COLUNA
STR0074           	          	,;	  	  	//XB_DESCRI //"Cod.Evento"
STR0074           	            ,;	  	  	//XB_DESCSPA //"Cod.Evento"
STR0074           	            ,;       	//XB_DESCENG //"Cod.Evento"
"MBB_CODIGO"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"03"				   				,;	     	//XB_COLUNA
STR0122        		          	,;	  	  	//XB_DESCRI //"Descricao"
STR0122        	   	            ,;	  	  	//XB_DESCSPA //"Descricao"
STR0122    	       	            ,;       	//XB_DESCENG //"Descricao"
"MBB_DESC"	    					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"5"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
""				   			   		,;	     	//XB_COLUNA
""      	             		    ,;	  	  	//XB_DESCRI
""		                       		,;	  	  	//XB_DESCSPA
""          			         	,;       	//XB_DESCENG
"MBB->MBB_CODIGO"	  				,;          //XB_CONTEM
""					   				})	   		//XB_WCONTEM

aAdd(alSXB,{"MBB"								,;    		//XB_ALIAS
"5"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
""				   			   		,;	     	//XB_COLUNA
""      	             		    ,;	  	  	//XB_DESCRI
""		                       		,;	  	  	//XB_DESCSPA
""          			         	,;       	//XB_DESCENG
"MBB->MBB_DESC" 	  				,;          //XB_CONTEM
""					   				})	   		//XB_WCONTEM


aAdd(alSXB,{"MBD"				   				,;    		//XB_ALIAS
"1"					   				,;         	//XB_TIPO
"01"				   				,;          //XB_SEQ
"DB"				   				,;	     	//XB_COLUNA
STR0177 				,;	  	  	//XB_DESCRI //"Acoes Painel Gestao"
STR0177 				,;	  	  	//XB_DESCSPA //"Acoes Painel Gestao"
STR0177 				,;       	//XB_DESCENG //"Acoes Painel Gestao"
"MBD" 								,;          //XB_CONTEM
""						   			})	  		//XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"2"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0178	   				,;	  	  	//XB_DESCRI //"Filial+Cod.Acao"
STR0178	   				,;	  	  	//XB_DESCSPA //"Filial+Cod.Acao"
STR0178	   				,;       	//XB_DESCENG //"Filial+Cod.Acao"
"" 									,;          //XB_CONTEM
""						   			})	    	//XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"01"				   				,;	     	//XB_COLUNA
STR0070							,;	  	  	//XB_DESCRI //"Filial"
STR0070                            ,;	  	  	//XB_DESCSPA //"Filial"
STR0070                       	    ,;       	//XB_DESCENG //"Filial"
"MBD_FILIAL"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"02"				   				,;	     	//XB_COLUNA
STR0088           	          	,;	  	  	//XB_DESCRI //"Cod.Acao"
STR0088           	            ,;	  	  	//XB_DESCSPA //"Cod.Acao"
STR0088           	            ,;       	//XB_DESCENG //"Cod.Acao"
"MBD_CODIGO"	  					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"4"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
"03"				   				,;	     	//XB_COLUNA
STR0122        		          	,;	  	  	//XB_DESCRI //"Descricao"
STR0122        	   	            ,;	  	  	//XB_DESCSPA //"Descricao"
STR0122    	       	            ,;       	//XB_DESCENG //"Descricao"
"MBD_DESC"	    					,;          //XB_CONTEM
""					   				})	  	    //XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"5"					  				,;         	//XB_TIPO
"01"				  				,;          //XB_SEQ
""				   			   		,;	     	//XB_COLUNA
""      	             		    ,;	  	  	//XB_DESCRI
""		                       		,;	  	  	//XB_DESCSPA
""          			         	,;       	//XB_DESCENG
"MBD->MBD_CODIGO"	  				,;          //XB_CONTEM
""					   				})	   		//XB_WCONTEM

aAdd(alSXB,{"MBD"								,;    		//XB_ALIAS
"5"					  				,;         	//XB_TIPO
"02"				  				,;          //XB_SEQ
""				   			   		,;	     	//XB_COLUNA
""      	             		    ,;	  	  	//XB_DESCRI
""		                       		,;	  	  	//XB_DESCSPA
""          			         	,;       	//XB_DESCENG
"MBD->MBD_DESC" 	  				,;          //XB_CONTEM
""					   				})	   		//XB_WCONTEM

dbSelectArea("SXB")
SXB->(dbSetOrder(1))

For nlI := 1 To Len(alSXB)
	If !Empty(alSXB[nlI,1])
		If !dbSeek(PadR(alSXB[nlI,1],6)+alSXB[nlI,2]+alSXB[nlI,3]+alSXB[nlI,4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf
		llSXB := .T.
		For nlJ :=1 To Len(alSXB[nlI])
			If FieldPos(alEstrut[nlJ]) > 0
				FieldPut(FieldPos(alEstrut[nlJ]),alSXB[nlI,nlJ])
			EndIf
		Next nlJ
		MsUnLock()
	EndIf
Next nlI

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ   AtuSX6  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX6                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AtuSX6()

Local cRet			:= ""
Local aSX6			:= {}
Local aEstru		:= {}
Local ni			:= 0
Local nx			:= 0

aEstru := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}


//		   X6_FIL	,X6_VAR			,X6_TIPO,X6_DESCRIC		,X6_DSCSPA		,X6_DSCENG		,X6_DESC1		,X6_DSCSPA1		,X6_DSCENG1		,X6_DESC2		,X6_DSCSPA2		,X6_DSCENG2		,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{"  "	,"MV_LJGEPRE","L"	,STR0179,STR0179,STR0179,""				,""				,""				,""				,""				,""				,".T."		,".T."		,".T."		,"S"		,"S"}) //"Habilita atualiza็ใo do Painel de Gestใo."###"Habilita atualiza็ใo do Painel de Gestใo."###"Habilita atualiza็ใo do Painel de Gestใo."

ProcRegua(Len(aSX6))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For ni := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[ni][1] + aSX6[ni][2]))
		cRet += STR0176 + aSX6[ni][2] + CRLF //"- Inclusใo do parโmetro : "
		RecLock("SX6",.T.)
		For nx := 1 to Len(aEstru)
			SX6->&(aEstru[nx]) := aSX6[ni][nx]
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0177 + CRLF + cRet //"AJUSTES NO SX6 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MyOpenSM0Ex   บAutor  ณMICROSIGA	          บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a abertura do SM0 exclusivo    		   				   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UpDate                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()
Local llOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		llOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !llOpen
	Aviso( STR0180, STR0181, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return(llOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GACLimpaSX    บAutor  ณMICROSIGA	      	  บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     | Inicialmente apaga registros ja criados em caso de reproc.	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UpDate                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACLimpaSX()
Local nlI		:= 0		//Contador de La็o
Local alDelSX2	:= {}       //Alias de tabela para remocao de chave primaria
Local alDelSIX	:= {}		//Alias de tabela para remocao de ํndices
Local alDelSXB	:= {}		//Nome de consultas padroes para remocao

SX2->( dbSetOrder(1) )
For nlI := 1 to len( alDelSX2 )
	If SX2->( dbSeek( alDelSX2[nlI] ) )
		TCSQLExec("DROP INDEX "+RetSQLName(alDelSX2[nlI])+"."+RetSQLName(alDelSX2[nlI])+"_UNQ")
		RecLock( "SX2", .F. )
		SX2->( dbDelete() )
		SX2->( msUnlock() )
	EndIf
Next nlI

SIX->( dbSetOrder(1) )
For nlI := 1 to len( alDelSIX )
	If SIX->( dbSeek( alDelSIX[nlI] ) )
		RecLock( "SIX", .F. )
		SIX->( dbDelete() )
		SIX->( msUnlock() )
	EndIf
Next nlI

SXB->( dbSetOrder(1) )
For nlI := 1 to len( alDelSXB )
	While SXB->( dbSeek( alDelSXB[nlI] ) )
		RecLock( "SXB", .F. )
		SXB->( dbDelete() )
		SXB->( msUnlock() )
	EndDo
Next nlI

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MENUEIC()	 บAutor  ณMICROSIGA	          บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     | Inclui novas opcoes no Menu		 							   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UpDate                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  /*
Static Function MENUEIC()
Local alMenuInc := {}
Local clRet     := ""

If AjustaMenu(alMenuInc,"SIGALOJA")
	clRet := "O menu do m๓dulo SIGALOJA foi atualizado." + CRLF
Else
	clRet := "Nใo foi necessแrio atualizar o menu m๓dulo SIGALOJA." + CRLF
Endif

Return clRet */

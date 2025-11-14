#INCLUDE "UPDFAT11.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ UPDFAT11()	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUpDate (SIX, SX2, SX3 e SX6) Ref. Log de Produto    	           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
User Function UPDFAT11()
Local clMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil                                               

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionแrios de dados para a "
clMsg += STR0002 //"implementa็ใo da melhoria relacionada ao Log de Produto. "

oMainWnd := MSDIALOG():Create()
oMainWnd:cName 		:= "oMainWnd"
oMainWnd:cCaption 	:= STR0003 //"Implementando Configurador de Log de Produto. "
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
ฑฑบFuncao    ณ FProc(lEnd) 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama rotinas de atualiza็ใo das tabelas SX.            		   บฑฑ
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
		aAdd( alRecnoSM0[nlI,3], FWGETCODFILIAL )			
		dbSkip()
	EndDo	
		
	If llOpen
		For nlI := 1 To Len(alRecnoSM0)
						
			SM0->(dbGoto(alRecnoSM0[nlI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			lMsFinalAuto := .F.

			clTexto += Replicate("-",128)+CHR(13)+CHR(10)
			clTexto += STR0010+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de arquivos.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ProcRegua(nlI)
			IncProc(STR0010+SM0->M0_CODIGO+SM0->M0_NOME)			 //"Empresa : "

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณLimpa chaves unicas e indices para atualiza็ใo qdo necessario       |      
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0011) //"Inํcio - Verificando chaves primแrias e ํndices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0011)			 //"Inํcio - Verificando chaves primแrias e ํndices..."
			clTexto += STR0012+CHR(13)+CHR(10) //"Verificando chaves primแrias e ํndices..."
							
			GACLimpaSX()  
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0013) //"Fim - Verificando chaves primแrias e ํndices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0013)	 //"Fim - Verificando chaves primแrias e ํndices..."
			
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de perguntas.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0014) //"Inํcio - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0014)			 //"Inํcio - Analisando Dicionario de Perguntas..."
			clTexto += STR0015+CHR(13)+CHR(10)   //"Analisando Dicionario de Perguntas..."
			
			AtuSX1()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - Analisando Dicionario de Perguntas..."

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de arquivos.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0017)			 //"Inํcio - Dicionario de Arquivos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0017)			 //"Inํcio - Dicionario de Arquivos"
			clTexto += STR0018+CHR(13)+CHR(10) //"Analisando Dicionario de Arquivos..."
			
			AtuSX2()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - Dicionario de Arquivos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - Dicionario de Arquivos"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0020)			 //"Inํcio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0020)			 //"Inํcio - Dicionario de Dados"
			clTexto += STR0021+CHR(13)+CHR(10)       //"Analisando Dicionario de Dados..."
			
			AtuSX3()                             
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0022)               //"Fim - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0022) //"Fim - Dicionario de Dados"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Tabela Temporแria|
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0023) //"Inํcio - Tabelas Temporแrias"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0023)   //"Inํcio - Tabelas Temporแrias"
			clTexto += STR0024+CHR(13)+CHR(10)    //"Analisando Tabela Temporแria..."
					
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0025) //"Fim - Tabelas Temporแrias"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0025) //"Fim - Tabelas Temporแrias"
			
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza parametros.           ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0026)			 //"Inํcio - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0026)			 //"Inํcio - Parametros"
			clTexto += STR0027+CHR(13)+CHR(10)  //"Analisando Parametros..."
			
			AtuSX6(SM0->M0_CODIGO)
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0028) //"Fim - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0028)			 //"Fim - Parametros"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os gatilhos.          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0029)			 //"Inํcio - Gatilhos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0029)			 //"Inํcio - Gatilhos"
			clTexto += STR0030+CHR(13)+CHR(10)    //"Analisando Gatilhos..."

			IncProc( dtoc( Date() )+" "+Time()+" "+STR0031) //"Fim - Gatilhos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0031) //"Fim - Gatilhos"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os ํndices.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0032) //"Inํcio - ํndices"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0032) //"Inํcio - ํndices"
			clTexto += STR0033+CHR(13)+CHR(10) //"Analisando arquivos de ํndices. "
			
			AtuSIX()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - ํndices"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - ํndices"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Consultas  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Consultas Padroes"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Consultas Padroes"
			clTexto += STR0036+CHR(13)+CHR(10)  //"Analisando consultas padroes..."

			IncProc( dtoc( Date() )+" "+Time()+" "+STR0037) //"Fim - Consultas Padroes"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0037) //"Fim - Consultas Padroes"
			
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Menus      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0038) //"Inํcio - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0038) //"Inํcio - Ajustando menus"
			clTexto += MenuEIC()
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0039) //"Fim - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0039) //"Fim - Ajustando menus"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChamar o alias de todas as tabelas alteradas para for็ar a cria็ใo  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0040) //"Inํcio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0040) //"Inํcio - Abrindo Tabelas"

			dbSelectArea("SDR")
			dbSelectArea("SDO")

			IncProc( dtoc( Date() )+" "+Time()+" "+STR0041) //"Fim - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0041) //"Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( llOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nlI 
		   
		If llOpen                                                                                      

			IncProc( dtoc( Date() )+" "+Time()+" "+STR0042 ) //"Atualiza็ใo Concluํda."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0042 ) //"Atualiza็ใo Concluํda."
			
			clTexto := STR0043+CHR(13)+CHR(10)+clTexto //"Log da Atualiza็ใo "
			__clFileLog := MemoWrite(Criatrab(,.f.)+".LOG",clTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0044 From 3,0 to 340,417 PIXEL //"Atualizacao Concluํda."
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |AtuSX1()  	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Tabela(SX1)	        		  						   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function AtuSX1()
PutSx1("LOGPROD","01",STR0087,STR0087,STR0087,"MV_CH1","D",8,0,0,"G","","",,"S","mv_par01",,,,'01/01/04',,,,,,,,,,,,,{STR0089},{STR0089},{STR0089})
PutSx1("LOGPROD","02",STR0088,STR0088,STR0088,"MV_CH2","D",8,0,0,"G","","",,"S","mv_par02",,,,'31/12/49',,,,,,,,,,,,,{STR0090},{STR0090},{STR0090})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |AtuSX2()  	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Tabela(SX2)	        		  						   บฑฑ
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
           "X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

aAdd(alSX2,{ "SDR" 								,; 		//X2_CHAVE
	   		""    								,;		//X2_PATH
			"SDR"+clNome		   				,;		//X2_ARQUIVO
			STR0045 					,;	    //X2_NOME //"Log de Produtos"
			STR0045 					,;	    //X2_NOMESPA //"Log de Produtos"
			STR0045  					,;	    //X2_NOMEENG //"Log de Produtos"
			0 									,;		//X2_DELET
			"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo 
			"E"									,;		//X2_MODOUN - (C)Compartilhado ou (E)Exclusivo
			"E"									,;		//X2_MODOEMP - (C)Compartilhado ou (E)Exclusivo						
			""									,;		//X2_TTS
			""									,;		//X2_ROTINA
			"DR_FILIAL+DR_PRODUTO+DR_ALIAS+DR_CAMPO+DTOS(DR_DATA)+DR_HORA",;		//X2_UNICO
			"S"										})	//X2_PYME
                                                                 
aAdd(alSX2,{ "SDO" 								,; 		//X2_CHAVE
	   		""    								,;		//X2_PATH
			"SDO"+clNome		   				,;		//X2_ARQUIVO
			STR0046 	,;	    //X2_NOME //"Cpos Ctrl Log Produto"
			STR0046 	,;	    //X2_NOMESPA //"Cpos Ctrl Log Produto"
			STR0046   	,;	    //X2_NOMEENG //"Cpos Ctrl Log Produto"
			0 									,;		//X2_DELET
			"E"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
			"E"									,;		//X2_MODOUN - (C)Compartilhado ou (E)Exclusivo
			"E"									,;		//X2_MODOEMP - (C)Compartilhado ou (E)Exclusivo									
			""									,;		//X2_TTS
			""									,;		//X2_ROTINA
			"DO_FILIAL+DO_TABELA+DO_CAMPO"		,;		//X2_UNICO
			"S"										})	//X2_PYME                 
			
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
	EndIf
Next nlI
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |AtuSX3()   	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Campos(SX3)     		  						           บฑฑ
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


alEstrut:= {"X3_ARQUIVO",	"X3_ORDEM"  ,	"X3_CAMPO"  ,	"X3_TIPO"   ,	"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO" ,	"X3_TITSPA" ,	"X3_TITENG" ,;
			"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",	"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",	"X3_F3"     ,	"X3_NIVEL"  ,;
			"X3_RESERV" ,	"X3_CHECK"  ,	"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,	"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",;
			"X3_CBOX"   ,	"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,	"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER" ,	"X3_PYME"}			
			
aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"01"							,;			//X3_ORDEM
			"DR_FILIAL"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			FWGETTAMFILIAL					,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0047			   			,; 			//X3_TITULO //"Filial"
			STR0047						,;  		//X3_TITSPA //"Filial"
			STR0047						,;      	//X3_TITENG //"Filial"
			STR0048   			,;	   		//X3_DESCRIC //"Filial de Controle"
			STR0048       		,;			//X3_DESCSPA //"Filial de Controle"
			STR0048       		,;			//X3_DESCENG //"Filial de Controle"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			""				   	 			,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			""				  				,;			//X3_RESERV
			""				 				,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"N"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME
			
aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"02"							,;			//X3_ORDEM
			"DR_PRODUTO"					,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			15								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0049			   			,; 			//X3_TITULO //"Produto"
			STR0049						,;  		//X3_TITSPA //"Produto"
			STR0049						,;      	//X3_TITENG //"Produto"
			STR0050   			,;	   		//X3_DESCRIC //"C๓digo do Produto"
			STR0050        		,;			//X3_DESCSPA //"C๓digo do Produto"
			STR0050       		,;			//X3_DESCENG //"C๓digo do Produto"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME
			
alPHelpPor := {STR0051} //"C๓digo de produto que sofreu altera็ใo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_PRODUTO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)  

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"03"							,;			//X3_ORDEM
			"DR_ALIAS"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			3								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0052	  			   			,; 			//X3_TITULO //"Alias"
			STR0052	 						,;  		//X3_TITSPA //"Alias"
			STR0052	  						,;      	//X3_TITENG //"Alias"
			STR0053   			,;	   		//X3_DESCRIC //"Alias de controle"
			STR0053         	,;			//X3_DESCSPA //"Alias de controle"
			STR0053        		,;			//X3_DESCENG //"Alias de controle"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME
			
alPHelpPor := {STR0054} //"Alias de controle referente ao log."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_ALIAS",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"04"							,;			//X3_ORDEM
			"DR_CAMPO"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			10								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0055	  			   			,; 			//X3_TITULO //"Campo"
			STR0055	 						,;  		//X3_TITSPA //"Campo"
			STR0055	  						,;      	//X3_TITENG //"Campo"
			STR0056   			,;	   		//X3_DESCRIC //"Campo de controle"
			STR0056           	,;			//X3_DESCSPA //"Campo de controle"
			STR0056           	,;			//X3_DESCENG //"Campo de controle"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME
			
alPHelpPor := {STR0091} //"Campo de controle referente ao log."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_CAMPO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)   

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"05"							,;			//X3_ORDEM
			"DR_DATA"						,;			//X3_CAMPO
			"D"								,;			//X3_TIPO
			8								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0057	  			   			,; 			//X3_TITULO //"Data"
			STR0057	 						,;  		//X3_TITSPA //"Data"
			STR0057	  						,;      	//X3_TITENG //"Data"
			STR0058   			,;	   		//X3_DESCRIC //"Data de altera็ใo"
			STR0058           	,;			//X3_DESCSPA //"Data de altera็ใo"
			STR0058           	,;			//X3_DESCENG //"Data de altera็ใo"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME
alPHelpPor := {STR0086} //"Data da altera็ใo do registro."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_DATA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)   
			
aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"06"							,;			//X3_ORDEM
			"DR_HORA"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			5								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0059	  			   			,; 			//X3_TITULO //"Hora"
			STR0059	 						,;  		//X3_TITSPA //"Hora"
			STR0059	  						,;      	//X3_TITENG //"Hora"
			STR0060   			,;	   		//X3_DESCRIC //"Hora de altera็ใo"
			STR0060           	,;			//X3_DESCSPA //"Hora de altera็ใo"
			STR0060            	,;			//X3_DESCENG //"Hora de altera็ใo"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME  

alPHelpPor := {STR0061} //"Hora de altera็ใo do campo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_HORA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)   

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"07"							,;			//X3_ORDEM
			"DR_USUARIO"					,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			6								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0062	  			   		,; 			//X3_TITULO //"Usuแrio"
			STR0062	 					,;  		//X3_TITSPA //"Usuแrio"
			STR0062	  					,;      	//X3_TITENG //"Usuแrio"
			STR0063   			,;	   		//X3_DESCRIC //"C๓digo do usuแrio"
			STR0063            	,;			//X3_DESCSPA //"C๓digo do usuแrio"
			STR0063             ,;			//X3_DESCENG //"C๓digo do usuแrio"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME  

alPHelpPor := {STR0064} //"C๓digo do usuแrio responsแvel pela altera็ใo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_USUARIO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"08"							,;			//X3_ORDEM
			"DR_VALANTE"					,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			50								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0065	  			,; 			//X3_TITULO //"Valor Anterior"
			STR0065	 			,;  		//X3_TITSPA //"Valor Anterior"
			STR0065	  			,;      	//X3_TITENG //"Valor Anterior"
			STR0066  	,;	   		//X3_DESCRIC //"Valor Anterior ม altera็ใo"
			STR0066    ,;			//X3_DESCSPA //"Valor Anterior ม altera็ใo"
			STR0066    ,;			//X3_DESCENG //"Valor Anterior ม altera็ใo"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME  

alPHelpPor := {STR0067} //"Valor anterior ม altera็ใo do campo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_VALANTE",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)     

aAdd(alSX3,{"SDR"							,;			//X3_ARQUIVO
			"09"							,;			//X3_ORDEM
			"DR_VALNOVO"					,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			50								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0068	  				,; 			//X3_TITULO //"Valor ap๓s"
			STR0068	 				,;  		//X3_TITSPA //"Valor ap๓s"
			STR0068	  				,;      	//X3_TITENG //"Valor ap๓s"
			STR0069  		,;	   		//X3_DESCRIC //"Valor ap๓s ม altera็ใo"
			STR0069     	,;			//X3_DESCSPA //"Valor ap๓s ม altera็ใo"
			STR0069    	,;			//X3_DESCENG //"Valor ap๓s ม altera็ใo"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr				   		,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			"S"								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"V"								,;			//X3_VISUAL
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
			"S"									})		//X3_PYME  

alPHelpPor := {STR0070} //"Valor ap๓s ม altera็ใo do campo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDR_VALNOVO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

aAdd(alSX3,{"SDO"						,;			//X3_ARQUIVO
		"01"							,;			//X3_ORDEM
		"DO_FILIAL"	 					,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		FWGETTAMFILIAL					,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0047	  			  		,; 			//X3_TITULO //"Filial"
		STR0047	 					,;  		//X3_TITSPA //"Filial"
		STR0047	  			  		,;      	//X3_TITENG //"Filial"
		STR0048	 		,;	   		//X3_DESCRIC //"Filial de Controle"
		STR0048   			,;			//X3_DESCSPA //"Filial de Controle"
		STR0048   			,;			//X3_DESCENG //"Filial de Controle"
		""								,;			//X3_PICTURE
		""								,;			//X3_VALID
		""					   			,;			//X3_USADO
		""								,;			//X3_RELACAO
		""								,;			//X3_F3
		1								,;			//X3_NIVEL
		""								,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		"S"								,;      	//X3_PROPRI
		"N"								,;      	//X3_BROWSE
		"V"								,;			//X3_VISUAL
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
		"S"									})		//X3_PYME
		
aAdd(alSX3,{"SDO"						,;			//X3_ARQUIVO
		"02"							,;			//X3_ORDEM
		"DO_TABELA"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		3								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0071	  			 		,; 			//X3_TITULO //"Tabela"
		STR0071	 			 		,;  		//X3_TITSPA //"Tabela"
		STR0071	  			  		,;      	//X3_TITENG //"Tabela"
		STR0072  	 		,;	   		//X3_DESCRIC //"C๓digo da tabela"
		STR0072   		  	,;			//X3_DESCSPA //"C๓digo da tabela"
		STR0072   			,;			//X3_DESCENG //"C๓digo da tabela"
		""								,;			//X3_PICTURE
		"A013VldCpo()" ,;			//X3_VALID
		clUsadoObr				   		,;			//X3_USADO
		""								,;			//X3_RELACAO
		"SX2PAD"						,;			//X3_F3
		1								,;			//X3_NIVEL
		clReservObr						,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		"S"								,;      	//X3_PROPRI
		"S"								,;      	//X3_BROWSE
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
		"S"									})		//X3_PYME  

alPHelpPor := {STR0073} //"C๓digo da tabela(SB1 ou SB5)."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDO_TABELA",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

aAdd(alSX3,{"SDO"						,;			//X3_ARQUIVO
		"03"							,;			//X3_ORDEM
		"DO_CAMPO"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		10								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0055	  				 		,; 			//X3_TITULO //"Campo"
		STR0055	 		   		 		,;  		//X3_TITSPA //"Campo"
		STR0055	  			  			,;      	//X3_TITENG //"Campo"
		STR0074  	 	  		,;	   		//X3_DESCRIC //"Campo da tabela"
		STR0074   		  	,;			//X3_DESCSPA //"Campo da tabela"
		STR0074   			,;			//X3_DESCENG //"Campo da tabela"
		""								,;			//X3_PICTURE
		"A013VldCpo()"  ,;			//X3_VALID
		clUsadoObr				   		,;			//X3_USADO
		""								,;			//X3_RELACAO
		""								,;			//X3_F3
		1								,;			//X3_NIVEL
		clReservObr						,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		"S"								,;      	//X3_PROPRI
		"S"								,;      	//X3_BROWSE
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
		"S"									})		//X3_PYME  

alPHelpPor := {STR0075} //"Campo da tabela(SB1 ou SB5)."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PDO_CAMPO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)			
			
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
ฑฑบFuncao    |AtuSX6()   	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Tabela(SX6)	  						           	   	   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSX6(clCodFilial)
Local llSx6       := .F.                    //Verifica se houve atualizacao
Local alSx6       := {}						//Array que armazenara os ํndices
Local alEstrut    := {}				        //Array com a estrutura da tabela SX6
Local nlI         := 0 						//Contador para laco
Local nlJ         := 0 						//Contador para laco
Local clAlias     := ''

alEstrut := { "X6_Filial","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			 "X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			 "X6_PROPRI", "X6_PYME"}

aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_USALOGP"		   														,;			//X6_VAR
		"L"																			,;			//X6_TIPO
		STR0077		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCSPA //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCENG //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCSPA1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCENG1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		STR0077		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		".T."																			,;			//X6_CONTEUD
		".T."																			,;			//X6_CONTSPA
		".T."																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME


aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_HCATSUP"		   														,;			//X6_VAR
		"L"																			,;			//X6_TIPO
		"Indica no processo de Precificacao, que sera herda"		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Indica no processo de Precificacao, que sera herda"		,;			//X6_DSCSPA //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Indica no processo de Precificacao, que sera herda"		,;			//X6_DSCENG //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"do produtos e Itens de precificacao de Categorias "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"do produtos e Itens de precificacao de Categorias "		,;			//X6_DSCSPA1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"do produtos e Itens de precificacao de Categorias "		,;			//X6_DSCENG1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Superiores a Categoria selecionada                "		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Superiores a Categoria selecionada                "		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Superiores a Categoria selecionada                "		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		".T."																			,;			//X6_CONTEUD
		".T."																			,;			//X6_CONTSPA
		".T."																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME



aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_TPEFETP"		   														,;			//X6_VAR
		"C"																			,;			//X6_TIPO
		"Tipo de Efetivacao da Publicacao. 1 Incremental "		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Tipo de Efetivacao da Publicacao. 1 Incremental "		,;			//X6_DSCSPA //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Tipo de Efetivacao da Publicacao. 1 Incremental "		,;			//X6_DSCENG //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Inclusao de Prod a Tab.Prc, com edicao. 2-Restri"		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Inclusao de Prod a Tab.Prc, com edicao. 2-Restri"		,;			//X6_DSCSPA1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Inclusao de Prod a Tab.Prc, com edicao. 2-Restri"		,;			//X6_DSCENG1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"tiva- apenas Prod da Publicacao, edicao restrita  "		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"tiva- apenas Prod da Publicacao, edicao restrita  "		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"tiva- apenas Prod da Publicacao, edicao restrita  "		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"1"																			,;			//X6_CONTEUD
		"1"																			,;			//X6_CONTSPA
		"1"																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME



aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_GREGNEG"		   														,;			//X6_VAR
		"L"																			,;			//X6_TIPO
		"Indica se, no PV, sera sugerido Tabela de Preco, "		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Indica se, no PV, sera sugerido Tabela de Preco, "   		,;			//X6_DSCSPA //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Indica se, no PV, sera sugerido Tabela de Preco, "		,;			//X6_DSCENG //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Condicao de Pagto a partir da Regra de Negocio  "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Condicao de Pagto a partir da Regra de Negocio  "		,;			//X6_DSCSPA1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Condicao de Pagto a partir da Regra de Negocio  "		,;			//X6_DSCENG1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		".F."																			,;			//X6_CONTEUD
		".F."																			,;			//X6_CONTSPA
		".F."																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME



aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_LJCATGP"		   														,;			//X6_VAR
		"L"																			,;			//X6_TIPO
		"Ativar um Grupo de Produtos a mais de uma Categori"		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Ativar um Grupo de Produtos a mais de uma Categori"		,;			//X6_DSCSPA //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Ativar um Grupo de Produtos a mais de uma Categori"		,;			//X6_DSCENG //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"a na estrutura                                    "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"a na estrutura                                    "		,;			//X6_DSCSPA1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"a na estrutura                                    "		,;			//X6_DSCENG1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		".T."																			,;			//X6_CONTEUD
		".T."																			,;			//X6_CONTSPA
		".T."																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME



aAdd(alSx6,{clCodFilial																,;			//X6_Filial
		"MV_LJCATRG"		   														,;			//X6_VAR
		"L"																			,;			//X6_TIPO
		"Ativar uma Ref. Grade a mais de uma Categoria na e"		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Ativar uma Ref. Grade a mais de uma Categoria na e"		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"Ativar uma Ref. Grade a mais de uma Categoria na e"		,;			//X6_DESCRIC //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"strutura  "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"strutura  "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		"strutura  "		,;			//X6_DESC1 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DESC2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCSPA2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		""		,;			//X6_DSCENG2 //"Parโmetro que identifica se utiliza o log de produto. (T=Sim;F=Nใo)"
		".T."																			,;			//X6_CONTEUD
		".T."																			,;			//X6_CONTSPA
		".T."																			,;			//X6_CONTENG
		""																			,;			//X6_PROPRI		
		""																				})		//X6_PYME



dbSelectArea("SX6")
SX6->(DbSetOrder(1))	

For nlI := 1 To Len(alSx6)
	If !Empty(alSx6[nlI,1]) .And. !Empty(alSx6[nlI,2])
		If !DbSeek(alSx6[nlI,1]+alSx6[nlI,2])
			RecLock("SX6",.T.)
		Else
			RecLock("SX6",.F.)
		EndIf
		aAdd(aArqUpd,alSx6[nlI,1])
		llSx6 := .T.
		If !(alSx6[nlI,1]$clAlias)
			clAlias += alSx6[nlI,1]+"/"
		EndIf
		For nlJ :=1 To Len(alSx6[nlI])
			If FieldPos(alEstrut[nlJ])>0
				FieldPut(FieldPos(alEstrut[nlJ]),alSx6[nlI,nlJ])
			EndIf
		Next nlJ
		MsUnLock()
	EndIf
Next nlI

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |AtuSIX()	  	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Indice(SIX) 						           	   	  	   บฑฑ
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


aAdd(alSix,{ "SDR"														,;  	//INDICE
			"1"								   							,;  	//ORDEM
			"DR_FILIAL+DR_PRODUTO+DR_ALIAS+DR_CAMPO+DTOS(DR_DATA)+DR_HORA"	,;		//CHAVE
			STR0079						,;  	//DESCRICAO //Produto + Alias + Campo + Data + Hora"
			STR0079	  					,; 		//DESCSPA //Produto + Alias + Campo + Data + Hora"
			STR0079						,; 		//DESCENG //Produto + Alias + Campo + Data + Hora"
			""															,; 		//PROPRI
			""															,;  	//F3
			""															,;  	//NICKNAME
			"S"																}) 	//SHOWPESQ
			
aAdd(alSix,{ "SDR"														,;  	//INDICE
			"2"								   							,;  	//ORDEM
			"DR_FILIAL+DTOS(DR_DATA)+DR_HORA+DR_PRODUTO+DR_ALIAS+DR_CAMPO"	,;		//CHAVE
			STR0080						,;  	//DESCRICAO //Data + Hora + Produto + Alias + Campo"
			STR0080	  					,; 		//DESCSPA //Data + Hora + Produto + Alias + Campo"
			STR0080						,; 		//DESCENG //Data + Hora + Produto + Alias + Campo"
			""															,; 		//PROPRI
			""															,;  	//F3
			""															,;  	//NICKNAME
			"S"																}) 	//SHOWPESQ
			
aAdd(alSix,{ "SDO"														,;  	//INDICE
			"1"								   							,;  	//ORDEM
			"DO_FILIAL+DO_TABELA+DO_CAMPO"								,;		//CHAVE
			STR0081			  						,;  	//DESCRICAO //Tabela + Campo"
			STR0081				  					,; 		//DESCSPA //Tabela + Campo"
			STR0081						   			,; 		//DESCENG //Tabela + Campo"
			""															,; 		//PROPRI
			""															,;  	//F3
			""															,;  	//NICKNAME
			"S"																}) 	//SHOWPESQ
			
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
ฑฑบFuncao    |MyOpenSM0Ex    บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a abertura do SM0 exclusivo   						       บฑฑ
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
	Aviso( STR0082, STR0083, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf
	
Return(llOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGACLimpaSX     บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicialmente apaga registros jแ criados em caso de reproc.	   บฑฑ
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
ฑฑบFuncao    |MENUEIC()	     บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui novas opcoes no Menu	 								   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Static Function MENUEIC()
Local alMenuInc := {}
Local clRet     := ""

If AjustaMenu(alMenuInc,"SIGALOJA")
	clRet := STR0084 + CRLF //"O menu do m๓dulo SIGALOJA foi atualizado."
Else
	clRet := STR0085 + CRLF //"Nใo foi necessแrio atualizar o menu m๓dulo SIGALOJA."
Endif
	
Return clRet 
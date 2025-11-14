#INCLUDE "UPDFAT09.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUPDFAT09  บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ UpDate SIX(Indice), SX2(Tabelas), SX3(Campos),	          บฑฑ
ฑฑบ          ณ e SXB(Consultas).                           	 			  บฑฑ
ฑฑบ          ณ Ref Grupo de Filiais                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Update                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDFAT09() 
Local clMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil                                               

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionแrios de dados para a "
clMsg += STR0002 //"implementa็ใo da melhoria relacionada ao Grupo de Filiais.   "

oMainWnd := MSDIALOG():Create()
oMainWnd:cName 		:= "oMainWnd"
oMainWnd:cCaption 	:= STR0003 //"Implementando Configurador de Grupo de Filiais."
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FProc    บ Autor ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chama todas rotinas de atualiza็ใo das tabelas SX.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ 1 - lEnd                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
			clTexto += STR0015+CHR(13)+CHR(10) //"Analisando Dicionario de Perguntas..."
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0016)	 //"Fim - Analisando Dicionario de Perguntas..."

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
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Gatilhos             .ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0020)			 //"Inํcio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0020)			 //"Inํcio - Dicionario de Dados"
			clTexto += STR0021+CHR(13)+CHR(10)       //"Analisando Dicionario de Dados..."
			
			AtuSX7()                             
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0022)               //"Fim - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0022) //"Fim - Dicionario de Dados"

			
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza parametros.           ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0023)			 //"Inํcio - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0023)			 //"Inํcio - Parametros"
			clTexto += STR0024+CHR(13)+CHR(10)  //"Analisando Parametros..."
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0025) //"Fim - Parametros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0025)			 //"Fim - Parametros"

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
			clTexto += STR0033+CHR(13)+CHR(10)  //"Analisando consultas padroes..."
			
			AtuSXB()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - Consultas Padroes"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0034) //"Fim - Consultas Padroes"
			
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Menus      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0035) //"Inํcio - Ajustando menus"
			clTexto += MenuEIC()
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0036) //"Fim - Ajustando menus"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0036) //"Fim - Ajustando menus"

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChamar o alias de todas as tabelas alteradas para for็ar a cria็ใo  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0037) //"Inํcio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0037) //"Inํcio - Abrindo Tabelas"

			dbSelectArea("SAU")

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSX2    บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Tabela(SX2)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SX2                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
           "X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"} //"X2_MODOUN","X2_MODOEMP",
				
aAdd(alSX2,{ "SAU" 								,; 		//X2_CHAVE
	   		""    								,;		//X2_PATH
			"SAU"+clNome		   				,;		//X2_ARQUIVO
			STR0042 					,;	    //X2_NOME //"Grupo de Filiais"
			STR0042 					,;	    //X2_NOMESPA //"Grupo de Filiais"
			STR0042 					,;	    //X2_NOMEENG //"Grupo de Filiais"
			0 									,;		//X2_DELET
			"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
			"C"									,;		//X2_MODOUN - (C)Compartilhado ou (E)Exclusivo
			"C"									,;		//X2_MODOEMP - (C)Compartilhado ou (E)Exclusivo						
			""									,;		//X2_TTS
			""									,;		//X2_ROTINA
			"AU_FILIAL+AU_CODGRUP+AU_CODFIL"	,;		//X2_UNICO
			"N"										})	//X2_PYME				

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSX7    บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Campos(SX7)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SX7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function AtuSX7()

Local aEstrut 	:= {}
Local aSX7 		:= {}
Local lSX7 		:= .F.
Local nI 		:= 0
Local nJ 		:= 0
Local cAlias 	:= ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{"AU_CODFIL","001","FWFILIALNAME(NIL,M->AU_CODFIL)","AU_NOMEFIL","P","N","",1,"","S",""})

dbSelectArea("SX7")
dbSetOrder(1)

For nI:= 1 To Len(aSX7)
	If !Empty(aSX7[nI][1])
    	If !dbSeek(PADR(aSX7[nI,1],Len(SX7->X7_CAMPO))+aSX7[nI,2])
			lSX7 := .T.

			If !(aSX7[nI,1]$cAlias)
				cAlias += aSX7[nI,1]+"/"
			EndIf

			RecLock("SX7",.T.)
			                                               
			For nJ:=1 To Len(aSX7[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
				EndIf
			Next
			                                               
			dbCommit()
			MsUnLock()
			IncProc()
		EndIf
	EndIf
Next

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSX3    บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Campos(SX3)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SX3                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function AtuSX3()
Local alSX3          := {}				//Array com os campos das tabelas
Local alEstrut       := {}              //Array com a estrutura da tabela SX3
Local alPHelpPor	 := {} 
Local alPHelpEng	 := {} 
Local alPHelpSpa	 := {}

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

aAdd(alSX3,{ "SAU"							,;			//X3_ARQUIVO
			"01"							,;			//X3_ORDEM
			"AU_FILIAL"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			FWGETTAMFILIAL					,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0043						,; 			//X3_TITULO //"Filial"
			STR0043						,;  		//X3_TITSPA //"Filial"
			STR0043						,;      	//X3_TITENG //"Filial"
			STR0044 			,;	   		//X3_DESCRIC //"Filial de Controle"
			STR0044 			,;			//X3_DESCSPA //"Filial de Controle"
			STR0044 			,;			//X3_DESCENG //"Filial de Controle"
			""								,;			//X3_PICTURE
			""								,;			//X3_VALID
			""		   						,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			1								,;			//X3_NIVEL
			""								,;			//X3_RESERV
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
			""								,;      	//X3_GRPSXG
			""								,;      	//X3_FOLDER
			""									})		//X3_PYME

aAdd(alSX3,{"SAU"							,;			//X3_ARQUIVO
			"02"							,;			//X3_ORDEM
			"AU_CODGRUP"					,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			3								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0045						,; 			//X3_TITULO //"C๓digo"
			STR0045						,;  		//X3_TITSPA //"C๓digo"
			STR0045					 	,;      	//X3_TITENG //"C๓digo"
			STR0046 	,;	   		//X3_DESCRIC //"C๓digo do grupo de filiais"
			STR0046 	,;			//X3_DESCSPA //"C๓digo do grupo de filiais"
			STR0046 	,;			//X3_DESCENG //"C๓digo do grupo de filiais"
			""								,;			//X3_PICTURE
			"EXISTCHAV('SAU',M->AU_CODGRUP)",;			//X3_VALID
			clUsadoObr						,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			0								,;			//X3_NIVEL						
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			""								,;      	//X3_PROPRI
			"S"								,;      	//X3_BROWSE
			"A"								,;			//X3_VISUAL
			"R"								,;      	//X3_CONTEXT
			""								,;      	//X3_OBRIGAT
			""								,;			//X3_VLDUSER
			""								,;      	//X3_CBOX
			""								,;      	//X3_CBOXSPA
			""								,;			//X3_CBOXENG
			""								,;      	//X3_PICTVAR
			"INCLUI"						,;			//X3_WHEN
			""								,;      	//X3_INIBRW
			""								,;      	//X3_GRPSXG
			""								,;      	//X3_FOLDER
			""									})		//X3_PYME
			
alPHelpPor := {"C๓digo Identificador do grupo de filiais."}
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PAU_CODGRUP",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
			
aAdd(alSX3,{"SAU"							,;			//X3_ARQUIVO
			"03"							,;			//X3_ORDEM
			"AU_DESCRI"						,;			//X3_CAMPO //"AU_DESCRI"
			"C"								,;			//X3_TIPO
			30								,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0048						,; 			//X3_TITULO //"Descri็ใo"
			STR0048						,;  		//X3_TITSPA //"Descri็ใo"
			STR0048					 	,;      	//X3_TITENG //"Descri็ใo"
			STR0049 ,;	   		//X3_DESCRIC //"Descri็ใo do grupo de filiais"
			STR0049 ,;			//X3_DESCSPA //"Descri็ใo do grupo de filiais"
			STR0049 ,;			//X3_DESCENG //"Descri็ใo do grupo de filiais"
			"@!"								,;			//X3_PICTURE
			""								,;			//X3_VALID
			clUsadoObr			   			,;			//X3_USADO
			""								,;			//X3_RELACAO
			""								,;			//X3_F3
			0								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			""								,;      	//X3_TRIGGER
			""								,;      	//X3_PROPRI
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
			""									})		//X3_PYME
			
alPHelpPor := {"Descri็ใo do grupo de filiais."}
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PAU_DESCRI",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 

aAdd(alSX3,{"SAU"							,;			//X3_ARQUIVO
			"04"							,;			//X3_ORDEM
			"AU_CODFIL"						,;			//X3_CAMPO
			"C"								,;			//X3_TIPO
			FWGETTAMFILIAL					,;			//X3_TAMANHO
			0								,;			//X3_DECIMAL
			STR0051					,; 			//X3_TITULO //"Cod.Filial"
			STR0051					,;  		//X3_TITSPA //"Cod.Filial"
			STR0051					,;      	//X3_TITENG //"Cod.Filial"
			STR0052  			,;	   		//X3_DESCRIC //"Codigo da Filial"
			STR0052  			,;			//X3_DESCSPA //"Codigo da Filial"
			STR0052  			,;			//X3_DESCENG //"Codigo da Filial"
			""								,;			//X3_PICTURE
			"A005VLDFIL()"					,;			//X3_VALID
			clUsadoObr						,;			//X3_USADO
			""								,;			//X3_RELACAO
			"SM0"							,;			//X3_F3
			0								,;			//X3_NIVEL
			clReservObr						,;			//X3_RESERV
			""								,;			//X3_CHECK
			"S"								,;      	//X3_TRIGGER
			""								,;      	//X3_PROPRI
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
			""			  					,;      	//X3_INIBRW
			"033"							,;      	//X3_GRPSXG
			""								,;      	//X3_FOLDER
			""									})		//X3_PYME
			
alPHelpPor := {STR0053} //"C๓digo da filial que faz parte do grupo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PAU_CODFIL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)

aAdd(alSX3,{"SAU"								,;			//X3_ARQUIVO
			"05"								,;			//X3_ORDEM
			"AU_NOMEFIL"						,;			//X3_CAMPO
			"C"									,;			//X3_TIPO
			15									,;			//X3_TAMANHO
			0									,;			//X3_DECIMAL
			STR0064			   				,; 			//X3_TITULO //"Filial."
			STR0064							,;  		//X3_TITSPA //"Filial."
			STR0064							,;      	//X3_TITENG //"Filial."
			STR0054  					,;	   		//X3_DESCRIC //"Nome da Filial"
			STR0054  					,;			//X3_DESCSPA //"Nome da Filial"
			STR0054   					,;			//X3_DESCENG //"Nome da Filial"
			""									,;			//X3_PICTURE
			""									,;			//X3_VALID
			clUsadoObr							,;			//X3_USADO
			"IF(!INCLUI,FWFILIALNAME(NIL,SAU->AU_CODFIL),'')" ,;			//X3_RELACAO
			""									,;			//X3_F3
			0									,;			//X3_NIVEL
			clReservNao							,;			//X3_RESERV
			""									,;			//X3_CHECK
			""									,;      	//X3_TRIGGER
			""									,;      	//X3_PROPRI
			"S"									,;      	//X3_BROWSE
			"V"									,;			//X3_VISUAL
			"V"									,;      	//X3_CONTEXT
			""									,;      	//X3_OBRIGAT
			""									,;			//X3_VLDUSER
			""									,;      	//X3_CBOX
			""									,;      	//X3_CBOXSPA
			""							   		,;			//X3_CBOXENG
			""							   		,;      	//X3_PICTVAR
			""							   		,;			//X3_WHEN
			"FWFILIALNAME(NIL,SAU->AU_CODFIL)"	,;      	//X3_INIBRW
			""									,;      	//X3_GRPSXG
			""									,;      	//X3_FOLDER
			""								   		})		//X3_PYME
			
alPHelpPor := {STR0055} //"Nome da filial que faz parte do grupo."
alPHelpEng := alPHelpPor
alPHelpSpa := alPHelpPor
PutHelp("PAU_NOMEFIL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	
ProcRegua(Len(alSX3))

dbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nlI:= 1 To Len(alSX3)
	If !Empty(alSX3[nlI][1])
		If SX3->( !dbSeek(alSX3[nlI,3]) )
			llSX3	:= .T.
			RecLock("SX3",.T.)
			
			aAdd(aArqUpd,alSX3[nlI,1])
			
			For nlJ:=1 To Len(alSX3[nlI])
				If FieldPos(alEstrut[nlJ])>0 .And. alSX3[nlI,nlJ] <> NIL
					FieldPut(FieldPos(alEstrut[nlJ]),alSX3[nlI,nlJ])
				EndIf
			Next nlJ
			
			MsUnLock()
			IncProc()
		Endif
	EndIf
Next nlI
			       
Return Nil  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSIX   บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Indice(SIX)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIX                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

aAdd(alSix,{ "SAU"								,;  	//INDICE
			"1"									,;  	//ORDEM
			"AU_FILIAL+AU_CODGRUP+AU_CODFIL"	,;		//CHAVE
			STR0056		,;  	//DESCRICAO //"Filial + Codigo + Cod. Filial"
			STR0056		,; 		//DESCSPA //"Filial + Codigo + Cod. Filial"
			STR0056		,; 		//DESCENG //"Filial + Codigo + Cod. Filial"
			""									,; 		//PROPRI
			""									,;  	//F3
			""									,;  	//NICKNAME
			"S"										}) 	//SHOWPESQ
			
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSXB   บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Consulta(SXB)                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SXB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/   
Static Function AtuSXB()
Local llSXB      := .F.                     //Verifica se houve atualizacao
Local alSXB      := {}						//Array que armazenara os indices
Local alEstrut   := {}				        //Array com a estrutura da tabela SXB
Local nlI        := 0 						//Contador para laco
Local nlJ        := 0 						//Contador para laco


alEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}

aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"1"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			"DB"					,;	     	//XB_COLUNA
			STR0057		,;	  	  	//XB_DESCRI //"Grupos de Filiais"
			STR0057		,;	  	  	//XB_DESCSPA //"Grupos de Filiais"
			STR0057		,;       	//XB_DESCENG //"Grupos de Filiais"
			"SAU" 					,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM
			
aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"2"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			"01"					,;	     	//XB_COLUNA
			STR0058	,;	  	  	//XB_DESCRI //"Filial + Codigo + Co"
			STR0058	,;	  	  	//XB_DESCSPA //"Filial + Codigo + Co"
			STR0058	,;       	//XB_DESCENG //"Filial + Codigo + Co"
			"" 						,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM
							
aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"4"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			"01"					,;	     	//XB_COLUNA
			STR0043	   			,;	  	  	//XB_DESCRI //"Filial"
			STR0043   				,;	  	  	//XB_DESCSPA //"Filial"
			STR0043				,;       	//XB_DESCENG //"Filial"
			"AU_FILIAL" 			,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM
			
aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"4"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			"02"					,;	     	//XB_COLUNA
			STR0045				,;	  	  	//XB_DESCRI //"C๓digo"
			STR0045				,;	  	  	//XB_DESCSPA //"C๓digo"
			STR0045	   			,;       	//XB_DESCENG //"C๓digo"
			"AU_CODGRUP" 			,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM
			
aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"4"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			"03"					,;	     	//XB_COLUNA
			STR0048	   			,;	  	  	//XB_DESCRI //"Descri็ใo"
			STR0048				,;	  	  	//XB_DESCSPA //"Descri็ใo"
			STR0048				,;       	//XB_DESCENG //"Descri็ใo"
			"AU_DESCRI" 			,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM    
			
aAdd(alSXB,{"SAU"					,;    		//XB_ALIAS
			"5"						,;         	//XB_TIPO
			"01"					,;          //XB_SEQ
			""	 					,;	     	//XB_COLUNA
			""						,;	  	  	//XB_DESCRI
			""						,;	  	  	//XB_DESCSPA
			""						,;       	//XB_DESCENG
			"SAU->AU_CODGRUP" 		,;          //XB_CONTEM
			""							})	  	//XB_WCONTEM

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMyOpenSM0ExบAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a abertura do SM0 exclusivo                          บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMO                                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	Aviso( STR0059, STR0060, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf
	
Return(llOpen)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบFuncao    |GACLimpaSX  บAutor  ณMicrosiga           บ Data ณ09/08/2010 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Inicialmente apaga registros jแ criados em caso de reproc. นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LimpaSX                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MENUEIC  บAutor  ณMicrosiga           บ Data ณ  09/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui novas op็๕es no Menu                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MENU                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MENUEIC()
Local alMenuInc := {}
Local clRet     := ""

If AjustaMenu(alMenuInc,"SIGALOJA")
	clRet := STR0061 + CRLF //"O menu do m๓dulo SIGALOJA foi atualizado."
Else
	clRet := STR0062 + CRLF //"Nใo foi necessแrio atualizar o menu m๓dulo SIGALOJA."
Endif
	
Return clRet    
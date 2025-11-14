#INCLUDE "Protheus.ch"
#INCLUDE "UPDFAT12.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ UPDFAT12()	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUpdate(SIX, SXB, SX1, SX2 e SX3) Ref.publicacoes de precos. 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
User Function UPDFAT12()

	Local clMsg := ""
	
	cArqEmp := "SigaMAT.Emp"
	__cInterNet := Nil                                               
	
	Private cMessage
	Private aArqUpd	 := {}
	Private aREOPEN	 := {}
	Private oMainWnd
	
	Set Dele On
	
	clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionแrios de dados para a "
	clMsg += STR0002 //"implementa็ใo da melhoria relacionada a publica็๕es de pre็os.   "
	
	oMainWnd := MSDIALOG():Create()
	oMainWnd:cName 		:= "oMainWnd"
	oMainWnd:cCaption 	:= STR0003 //"Implementando Configurador de publica็๕es de pre็os."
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
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Static Function FProc(lEnd)

	Local clTexto    	:= '' 				//Exibira o log ao final do processo
	Local clMask     	:= STR0104 //"Arquivos Texto (*.TXT) |*.txt|"
	Local nlI        	:= 0                //Contador para laco
	Local alRecnoSM0 	:= {}			
	Local llOpen     	:= .F. 				//Retorna se conseguiu acesso exclusivo a base de dados
	
	/********************************************************************************************
	Inicia o processamento.
	********************************************************************************************/
	IncProc(STR0008) 	//"Verificando integridade dos dicionแrios...."
	Conout(STR0008) 	//"Verificando integridade dos dicionแrios...."
	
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
				RpcSetType(2) 
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
				lMsFinalAuto := .F.
	
				clTexto += Replicate("-",128)+CHR(13)+CHR(10)
				clTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza o dicionario de arquivos.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ProcRegua(nlI)
				IncProc(STR0009+SM0->M0_CODIGO+SM0->M0_NOME)			 //"Empresa : "
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณLimpa chaves unicas e indices para atualiza็ใo qdo necessario       |      
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0010) //"Inํcio - Verificando chaves primแrias e ํndices..."
				Conout( dtoc( Date() )+" "+Time()+" "+STR0010)			 //"Inํcio - Verificando chaves primแrias e ํndices..."
				clTexto += STR0011+CHR(13)+CHR(10) //"Verificando chaves primแrias e ํndices..."
								
				GACLimpaSX()
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0012) //"Fim - Verificando chaves primแrias e ํndices..."
				Conout( dtoc( Date() )+" "+Time()+" "+STR0012)	 //"Fim - Verificando chaves primแrias e ํndices..."
				
		        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza o dicionario de perguntas.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0013) //"Inํcio - Analisando Dicionario de Perguntas..."
				Conout( dtoc( Date() )+" "+Time()+" "+STR0013)			 //"Inํcio - Analisando Dicionario de Perguntas..."
				clTexto += STR0014+CHR(13)+CHR(10)  //"Analisando Dicionario de Perguntas..."
				
				AtuSX1() 
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0015) //"Fim - Analisando Dicionario de Perguntas..."
				Conout( dtoc( Date() )+" "+Time()+" "+STR0015) //"Fim - Analisando Dicionario de Perguntas..."
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza o dicionario de arquivos.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0016)			 //"Inํcio - Dicionario de Arquivos"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0016)			 //"Inํcio - Dicionario de Arquivos"
				clTexto += STR0017+CHR(13)+CHR(10) //"Analisando Dicionario de Arquivos..."
				
				AtuSX2()
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0018) //"Fim - Dicionario de Arquivos"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0018) //"Fim - Dicionario de Arquivos"
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza o dicionario de dados.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0019)			 //"Inํcio - Dicionario de Dados"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0019)			 //"Inํcio - Dicionario de Dados"
				clTexto += STR0020+CHR(13)+CHR(10)       //"Analisando Dicionario de Dados..."
				
				AtuSX3()                             
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0021)               //"Fim - Dicionario de Dados"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0021) //"Fim - Dicionario de Dados"
				
		        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza parametros.           ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0022)			 //"Inํcio - Parametros"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0022)			 //"Inํcio - Parametros"
				clTexto += STR0023+CHR(13)+CHR(10)  //"Analisando Parametros..."
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0024) //"Fim - Parametros"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0024)			 //"Fim - Parametros"
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza os gatilhos.          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0025)			 //"Inํcio - Gatilhos"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0025)			 //"Inํcio - Gatilhos"
				clTexto += STR0026+CHR(13)+CHR(10)    //"Analisando Gatilhos..."

				IncProc( dtoc( Date() )+" "+Time()+" "+STR0027) //"Fim - Gatilhos"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0027) //"Fim - Gatilhos"
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza os ํndices.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0028) //"Inํcio - ํndices"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0028) //"Inํcio - ํndices"
				clTexto += STR0029+CHR(13)+CHR(10) //"Analisando arquivos de ํndices. "
				
				AtuSIX()
				
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0030) //"Fim - ํndices"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0030) //"Fim - ํndices"
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza Consultas  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0031) //"Inํcio - Consultas Padroes"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0031) //"Inํcio - Consultas Padroes"
				clTexto += STR0032+CHR(13)+CHR(10)  //"Analisando consultas padroes..."
				
				AtuSXB()

				IncProc( dtoc( Date() )+" "+Time()+" "+STR0033) //"Fim - Consultas Padroes"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0033) //"Fim - Consultas Padroes"
				
		        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza Menus      ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0034) //"Inํcio - Ajustando menus"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0034) //"Inํcio - Ajustando menus"
				clTexto += MenuEIC()
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0035) //"Fim - Ajustando menus"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0035) //"Fim - Ajustando menus"

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณChamar o alias de todas as tabelas alteradas para for็ar a cria็ใo  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0036) //"Inํcio - Abrindo Tabelas"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0036) //"Inํcio - Abrindo Tabelas"
	
				dbSelectArea("SAX")
				dbSelectArea("SAY")
				dbSelectArea("SAZ")
	
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0037) //"Fim - Abrindo Tabelas"
				Conout( dtoc( Date() )+" "+Time()+" "+STR0037) //"Fim - Abrindo Tabelas"
				
				RpcClearEnv()
				If !( llOpen := MyOpenSm0Ex() )
					Exit 
				EndIf 
			Next nlI 
			   
			If llOpen                                                                                      
	
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0038 ) //"Atualiza็ใo Concluํda."
				Conout( dtoc( Date() )+" "+Time()+" "+STR0038 ) //"Atualiza็ใo Concluํda."
				
				clTexto := STR0039+CHR(13)+CHR(10)+clTexto //"Log da Atualiza็ใo "
				__clFileLog := MemoWrite(Criatrab(,.f.)+".LOG",clTexto)
				DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
				DEFINE MSDIALOG oDlg TITLE STR0040 From 3,0 to 340,417 PIXEL //"Atualizacao Concluํda."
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
ฑฑบPrograma  ณ AtuSX1() 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Tabela(SX1)	    			   						   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
	                 
	aAdd(alPHelpPor,STR0105)  	//"Planilha de forma็ใo de pre็o para "
	aAdd(alPHelpPor,STR0106)  	//"composi็ใo do pre็o sugerido."
	
	aAdd(alHelpEng,STR0105)  	//"Planilha de forma็ใo de pre็o para "
	aAdd(alHelpEng,STR0106)  	//"composi็ใo do pre็o sugerido."
	
	aAdd(alHelpSpa,STR0105) 	//"Planilha de forma็ใo de pre็o para "
	aAdd(alHelpSpa,STR0106) 	//"composi็ใo do pre็o sugerido."
 
	aAdd(alSX1,{"MTA325" 	,;		//X1_GRUPO
	 	"01"				,;		//X1_ORDEM
	 	STR0041				,;		//X1_PERGUNT //"Planilha"
	 	STR0041				,;		//X1_PERSPA //"Planilha"
	 	STR0041				,;		//X1_PERENG //"Planilha"
	  	"MV_CH1"			,;		//X1_VARIAVL
	   	"C"					,;		//X1_TIPO
	   	20					,;		//X1_TAMANHO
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
		""						})	//X1_HELP		  																				

	alPHelpPor 	:= {}	 
	               
	aAdd(alPHelpPor,STR0107) //"Data de inํcio para composi็ใo dos"
	aAdd(alPHelpPor,STR0108) //"dados gerenciais."
			
	aAdd(alHelpEng,STR0107) //"Data de inํcio para composi็ใo dos"
	aAdd(alHelpEng,STR0108) //"dados gerenciais."
	
	aAdd(alHelpSpa,STR0107) //"Data de inํcio para composi็ใo dos"
	aAdd(alHelpSpa,STR0108) //"dados gerenciais."
	 																									
	aAdd(alSX1,{"MTA325"	,;		//X1_GRUPO
		"02"				,;		//X1_ORDEM
		STR0043				,;		//X1_PERGUNT //"Data de?"
		STR0043				,;		//X1_PERSPA //"Data de?"
		STR0043				,;		//X1_PERENG //"Data de?"
		"MV_CH2"			,;		//X1_VARIAVL
		"D"					,;		//X1_TIPO
   		8					,;		//X1_TAMANHO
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
   		alPHelpPor	   		,;		//aHelpPor	
		alHelpEng			,;		//aHelpEng
		alHelpSpa			,;  	//aHelpSpa
		""						})	//X1_HELP

	alPHelpPor 	:= {} 
		               
	aAdd(alPHelpPor,STR0109)   //"Data de t้rmino para composi็ใo dos"
	aAdd(alPHelpPor,STR0108)  //"dados gerenciais."
	
	aAdd(alHelpEng,STR0109) //"Data de t้rmino para composi็ใo dos"
	aAdd(alHelpEng,STR0108)  //"dados gerenciais."
	
	aAdd(alHelpSpa,STR0109) //"Data de t้rmino para composi็ใo dos"
	aAdd(alHelpSpa,STR0108)   //"dados gerenciais."
				   				
	aAdd(alSX1,{"MTA325"	,;		//X1_GRUPO
	 	"03"				,;		//X1_ORDEM
	 	STR0110				,;		//X1_PERGUNT //"Data ate?"
	 	STR0110				,;		//X1_PERSPA //"Data ate?"
	 	STR0110				,;		//X1_PERENG //"Data ate?"
	  	"MV_CH3"			,;		//X1_VARIAVL
	   	"D"					,;		//X1_TIPO
	   	8					,;		//X1_TAMANHO
   		0					,;		//X1_DECIMAL
   		0					,;		//X1_PRESEL
   		"G"					,;		//X1_GSC
   		""					,;		//X1_VALID
   		""					,;		//X1_F3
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
   		alPHelpPor		    ,;		//aHelpPor	
		alHelpEng			,;		//aHelpEng
		alHelpSpa			,;  	//aHelpSpa
   		""						})	//X1_HELP  
	  
	alPHelpPor 	:= {}	
	aAdd(alPHelpPor,STR0111) //"Selecionar Categorias?"
	
	aAdd(alHelpEng,STR0111)  //"Selecionar Categorias?"
	
	aAdd(alHelpSpa,STR0111)  //"Selecionar Categorias?"
	
			 	   		
	aAdd(alSX1,{"MTA325" 	,;		//X1_GRUPO
	 	"04"				,;		//X1_ORDEM
	 	STR0111				,;		//X1_PERGUNT //"Selecionar Categorias?"
	 	STR0111				,;		//X1_PERSPA //"Selecionar Categorias?"
	 	STR0111				,;		//X1_PERENG //"Selecionar Categorias?"
		"MV_CH4"			,;		//X1_VARIAVL		   		
	 	"C"					,;		//X1_TIPO
	  	1					,;		//X1_TAMANHO
	   	0					,;		//X1_DECIMAL
	   	0					,;		//X1_PRESEL
	   	"K"					,;		//X1_GSC
	   	""					,;		//X1_VALID
	   	""					,;		//X1_F3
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
	   	""						})	//X1_HELP		   		
		   				   			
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
	
	//Incluido manualmente o conteudo "SIM" no checkBox, a fun็ใo PutSX1 preenche os campos de op็๕es apenas para campos tipo "COMBO"
	SX1->(dbSelectArea( "SX1" ))
	SX1->(dbSetOrder( 1 ))

	If SX1->(DbSeek( PADR("MTA325",10) + "04" ))
		RecLock("SX1",.F.)
			SX1->X1_DEF01   := STR0112 //"Sim"
	  		SX1->X1_DEFSPA1 := STR0112 //"Sim"
	   		SX1->X1_DEFENG1 := STR0112    //"Sim"
	   		SX1->X1_CNT01   := "1;"
		SX1->(MsUnlock())
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuSX2() 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Tabela(SX2)   			   						 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
	
	aAdd(alSX2,{"SAX" 								,; 		//X2_CHAVE
		   		""    								,;		//X2_PATH
				"SAX"+clNome		   				,;		//X2_ARQUIVO
				STR0048 							,;	    //X2_NOME //"Publica็๕es de Pre็os"
				STR0048 							,;	    //X2_NOMESPA //"Publica็๕es de Pre็os"
				STR0048  							,;	    //X2_NOMEENG //"Publica็๕es de Pre็os"
				0 									,;		//X2_DELET
				"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				""									,;		//X2_TTS
				""									,;		//X2_ROTINA
				"AX_FILIAL+AX_CODIGO"				,;		//X2_UNICO
				"S"									})	//X2_PYME 
				
	aAdd(alSX2,{"SAY" 								,; 		//X2_CHAVE
		   		""    								,;		//X2_PATH
				"SAY"+clNome		   				,;		//X2_ARQUIVO
				STR0049 							,;	    //X2_NOME //"Itens das publica็๕es de Pre็os"
				STR0049								,;	    //X2_NOMESPA //"Itens das publica็๕es de Pre็os"
				STR0049								,;	    //X2_NOMEENG //"Itens das publica็๕es de Pre็os"
				0 									,;		//X2_DELET
				"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				""									,;		//X2_TTS
				""									,;		//X2_ROTINA
				"AY_FILIAL+AY_CODIGO+AY_PRODUTO"	,;		//X2_UNICO
				"S"									})	//X2_PYME

	aAdd(alSX2,{"SAZ" 								,; 		//X2_CHAVE
		   		""    								,;		//X2_PATH
				"SAZ"+clNome		   				,;		//X2_ARQUIVO
				STR0050 							,;	    //X2_NOME //"Publica็๕es X Filiais"
				STR0050								,;	    //X2_NOMESPA //"Publica็๕es X Filiais"
				STR0050			   					,;	    //X2_NOMEENG //"Publica็๕es X Filiais"
				0 									,;		//X2_DELET
				"C"									,;		//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				""									,;		//X2_TTS
				""									,;		//X2_ROTINA
				"AZ_FILIAL+AZ_CODIGO+AZ_CODFIL"		,;		//X2_UNICO
				"S"									})	//X2_PYME				
	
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
ฑฑบPrograma  ณ AtuSX3() 	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Campos(SX3)				   						 	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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

	
	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"01"							,;			//X3_ORDEM
		"AX_FILIAL"						,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		FwSizeFilial()					,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0051			   				,; 			//X3_TITULO //"Filial"
		STR0051							,;  		//X3_TITSPA //"Filial"
		STR0051							,;      	//X3_TITENG //"Filial"
		STR0052   						,;	   		//X3_DESCRIC //"Filial de Controle"
		STR0052 						,;			//X3_DESCSPA //"Filial de Controle"
		STR0052 						,;			//X3_DESCENG //"Filial de Controle"
		""								,;			//X3_PICTURE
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
		""								,;      	//X3_GRPSXG
		""								,;      	//X3_FOLDER
		""									})		//X3_PYME
				
	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"02"							,;			//X3_ORDEM
		"AX_CODIGO"						,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		6								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0053			   				,; 			//X3_TITULO //"C๓digo"
		STR0053							,;  		//X3_TITSPA //"C๓digo"
		STR0053					   		,;      	//X3_TITENG //"C๓digo"
		STR0054   						,;	   		//X3_DESCRIC //"C๓digo da publica็ใo"
		STR0054  	   					,;			//X3_DESCSPA //"C๓digo da publica็ใo"
		STR0054   						,;			//X3_DESCENG //"C๓digo da publica็ใo"
		""								,;			//X3_PICTURE
		"EXISTCHAV('SAX')"				,;			//X3_VALID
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
		            		          
	AADD(alPHelpPor,STR0113) //"C๓digo que identifica a publica็ใo"
	AADD(alPHelpPor,STR0114) //"de pre็os."

	AAdd(alPHelpSpa,STR0113) //"C๓digo que identifica a publica็ใo"
	AAdd(alPHelpSpa,STR0114) //"de pre็os."
	
	AAdd(alPHelpEng,STR0113) //"C๓digo que identifica a publica็ใo"
	AAdd(alPHelpEng,STR0114) //"de pre็os."
	
	PutHelp("PAX_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor := {}  
		
	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"03"							,;			//X3_ORDEM
		"AX_DESCRI"						,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		30								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0056			   				,; 			//X3_TITULO //"Descri็ใo"
		STR0056							,;  		//X3_TITSPA //"Descri็ใo"
		STR0056							,;      	//X3_TITENG //"Descri็ใo"
		STR0057   						,;	   		//X3_DESCRIC //"Descri็ใo da publica็ใo"
		STR0057  						,;			//X3_DESCSPA //"Descri็ใo da publica็ใo"
		STR0057   						,;			//X3_DESCENG //"Descri็ใo da publica็ใo"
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
		          		         
	AADD(alPHelpPor,STR0115) //"Descri็ใo que identifica a publica็ใo"
	AADD(alPHelpPor,STR0114) //"de pre็os."
	
	AAdd(alPHelpSpa,STR0115) //"Descri็ใo que identifica a publica็ใo"
	AAdd(alPHelpSpa,STR0114) //"de pre็os."
	
	AAdd(alPHelpEng,STR0115) //"Descri็ใo que identifica a publica็ใo"
	AAdd(alPHelpEng,STR0114) //"de pre็os."
	
	PutHelp("PAX_DESCRI",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)  
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"04"							,;			//X3_ORDEM
		"AX_DATAINI"					,;			//X3_CAMPO
		"D"								,;			//X3_TIPO
		8								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0059			   				,; 			//X3_TITULO //"Data Inicial"
		STR0059							,;  		//X3_TITSPA //"Data Inicial"
		STR0059							,;      	//X3_TITENG //"Data Inicial"
		STR0060    						,;	   		//X3_DESCRIC //"Data inํcio ving๊ncia"
		STR0060  						,;			//X3_DESCSPA //"Data inํcio ving๊ncia"
		STR0060  						,;			//X3_DESCENG //"Data inํcio ving๊ncia"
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
			        
	AADD(alPHelpPor,STR0116) //"Data de inํcio de vig๊ncia para a"
	AADD(alPHelpPor,STR0117) //"tabela de pre็os."

	AAdd(alPHelpSpa,STR0116) //"Data de inํcio de vig๊ncia para a"
	AAdd(alPHelpSpa,STR0117) //"tabela de pre็os."
	
	AAdd(alPHelpEng,STR0116) //"Data de inํcio de vig๊ncia para a"
	AAdd(alPHelpEng,STR0117) //"tabela de pre็os."
	
	PutHelp("PAX_DATAINI",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"05"							,;			//X3_ORDEM
		"AX_HORAINI"					,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		05								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0062			   	   			,; 			//X3_TITULO //"Hora Inicial"
		STR0062				   			,;  		//X3_TITSPA //"Hora Inicial"
		STR0062							,;      	//X3_TITENG //"Hora Inicial"
		STR0063    						,;	   		//X3_DESCRIC //"Hora inํcio ving๊ncia"
		STR0063 						,;			//X3_DESCSPA //"Hora inํcio ving๊ncia"
		STR0063  	   					,;			//X3_DESCENG //"Hora inํcio ving๊ncia"
		"99:99"							,;			//X3_PICTURE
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

	AADD(alPHelpPor,STR0118) //"Hora de inํcio de vig๊ncia para a"
	AADD(alPHelpPor,STR0117) //"tabela de pre็os."

	AAdd(alPHelpSpa,STR0118) //"Hora de inํcio de vig๊ncia para a"
	AAdd(alPHelpSpa,STR0117) //"tabela de pre็os."
	
	AAdd(alPHelpEng,STR0118) //"Hora de inํcio de vig๊ncia para a"
	AAdd(alPHelpEng,STR0117) //"tabela de pre็os."
	
	PutHelp("PAX_HORAINI",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"06"							,;			//X3_ORDEM
		"AX_GRUPFIL"					,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		3								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0065			   				,; 			//X3_TITULO //"Grp. Filiais"
		STR0065							,;  		//X3_TITSPA //"Grp. Filiais"
		STR0065							,;      	//X3_TITENG //"Grp. Filiais"
		STR0066    						,;	   		//X3_DESCRIC //"Grupo de Filiais"
		STR0066 						,;			//X3_DESCSPA //"Grupo de Filiais"
		STR0066  						,;			//X3_DESCENG //"Grupo de Filiais"
		""					   			,;			//X3_PICTURE
		"Vazio() .Or. ExistCpo('SAU')" 	,;	   		//X3_VALID
		clUsadoOpc						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		"SAU"							,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservOpc				   		,;			//X3_RESERV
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
		""								})			//X3_PYME 
		          		          
	AADD(alPHelpPor,STR0119) //"Grupo de filiais para gera็ใo da tabela"
	AADD(alPHelpPor,STR0114) //"de pre็os."

	AAdd(alPHelpSpa,STR0119) //"Grupo de filiais para gera็ใo da tabela"
	AAdd(alPHelpSpa,STR0114) //"de pre็os."
	
	AAdd(alPHelpEng,STR0119) //"Grupo de filiais para gera็ใo da tabela"
	AAdd(alPHelpEng,STR0114) //"de pre็os."
	
	PutHelp("PAX_GRUPFIL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAX"					,;			//X3_ARQUIVO
		"07"							,;			//X3_ORDEM
		"AX_ATIVO"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		1								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0068			   				,; 			//X3_TITULO //"Tab.Ativa?"
		STR0068							,;  		//X3_TITSPA //"Tab.Ativa?"
		STR0068				   			,;      	//X3_TITENG //"Tab.Ativa?"
		STR0069    						,;	   		//X3_DESCRIC //"Tabela Ativa?"
		STR0069 						,;			//X3_DESCSPA //"Tabela Ativa?"
		STR0069 						,;			//X3_DESCENG //"Tabela Ativa?"
		""					   			,;			//X3_PICTURE
		""							   	,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		"'1'"							,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservObr				   		,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		""								,;      	//X3_PROPRI
		"S"								,;      	//X3_BROWSE
		"A"								,;			//X3_VISUAL
		"R"								,;      	//X3_CONTEXT
		""								,;      	//X3_OBRIGAT
		""								,;			//X3_VLDUSER
		"1=Sim;2=Nใo"					,;      	//X3_CBOX
		""								,;      	//X3_CBOXSPA
		""								,;			//X3_CBOXENG
		""								,;      	//X3_PICTVAR
		""								,;			//X3_WHEN
		""								,;      	//X3_INIBRW
		""								,;      	//X3_GRPSXG
		""								,;      	//X3_FOLDER
		""									})		//X3_PYME 
	              
	AADD(alPHelpPor,STR0120) 	//"Indica se a tabela de pre็os deverแ ser"
	AADD(alPHelpPor,STR0121)	//"gerada ativa ou nใo."

	AAdd(alPHelpSpa,STR0120) 	//"Indica se a tabela de pre็os deverแ ser"
	AAdd(alPHelpSpa,STR0121)  	//"gerada ativa ou nใo."
	
	AAdd(alPHelpEng,STR0120) 	//"Indica se a tabela de pre็os deverแ ser"
	AAdd(alPHelpEng,STR0121)   	//"gerada ativa ou nใo."
	
	PutHelp("PAX_ATIVO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAX"					,;		//X3_ARQUIVO
		"08"							,;		//X3_ORDEM
		"AX_EFETIVO"				   	,;		//X3_CAMPO
		"C"								,;		//X3_TIPO
		1								,;		//X3_TAMANHO
		0								,;		//X3_DECIMAL
		STR0122			   				,; 		//X3_TITULO //"Efetivada?"
		STR0122							,;  	//X3_TITSPA //"Efetivada?"
		STR0122				   			,;  	//X3_TITENG //"Efetivada?"
		STR0088    						,;		//X3_DESCRIC //"Publica็ใo Efetivada?"
		STR0088							,;		//X3_DESCSPA //"Publica็ใo Efetivada?"
		STR0088							,;		//X3_DESCENG //"Publica็ใo Efetivada?"
		""					   			,;		//X3_PICTURE
		""							   	,;		//X3_VALID
		clUsadoNao						,;		//X3_USADO
		"'3'"						   	,;		//X3_RELACAO
		""								,; 		//X3_F3
		0								,;		//X3_NIVEL
		clReservOpc						,;		//X3_RESERV
		""								,;		//X3_CHECK
		""								,; 		//X3_TRIGGER
		""								,; 		//X3_PROPRI
		"N"								,;  	//X3_BROWSE
		"V"								,;		//X3_VISUAL
		"R"								,;  	//X3_CONTEXT
		""								,;  	//X3_OBRIGAT
		""								,;		//X3_VLDUSER
		STR0123							,; 		//X3_CBOX //"1=Efetivada;2=Parcialmente efetivada;3=Em composicao"
		""								,;  	//X3_CBOXSPA
		""								,;		//X3_CBOXENG
		""								,;  	//X3_PICTVAR
		""								,;		//X3_WHEN
		""								,;  	//X3_INIBRW
		""								,;  	//X3_GRPSXG
		""								,;  	//X3_FOLDER
		""									})	//X3_PYME 

	AADD(alPHelpPor,STR0124) //"Indica o status da publica็ใo de pre็o."
	AADD(alPHelpEng,"")
	AADD(alPHelpSpa,"")
	PutHelp("PAX_EFETIVO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)	
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"01"							,;			//X3_ORDEM
		"AY_FILIAL"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		FwSizeFilial()					,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0051			   				,; 			//X3_TITULO //"Filial"
		STR0051							,;  		//X3_TITSPA //"Filial"
		STR0051				   			,;      	//X3_TITENG //"Filial"
		STR0052    						,;	   		//X3_DESCRIC //"Filial de Controle"
		STR0052 						,;			//X3_DESCSPA //"Filial de Controle"
		STR0052 						,;			//X3_DESCENG //"Filial de Controle"
		""					   			,;			//X3_PICTURE
		""			  				 	,;			//X3_VALID
		""								,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		1								,;			//X3_NIVEL
		""			 			   		,;			//X3_RESERV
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
		
	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"02"							,;			//X3_ORDEM
		"AY_CODIGO"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		6								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0053			   				,; 			//X3_TITULO //"C๓digo"
		STR0053							,;  		//X3_TITSPA //"C๓digo"
		STR0053				   			,;      	//X3_TITENG //"C๓digo"
		STR0071    						,;	   		//X3_DESCRIC //"C๓digo da publicacใo"
		STR0071   						,;			//X3_DESCSPA //"C๓digo da publicacใo"
		STR0071   						,;			//X3_DESCENG //"C๓digo da publicacใo"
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
		        		          
	AADD(alPHelpPor,STR0113) 	//"C๓digo que identifica a publica็ใo"
	AADD(alPHelpPor,STR0125)	//"de pre็o."

	AAdd(alPHelpSpa,STR0113) 	//"C๓digo que identifica a publica็ใo"
	AAdd(alPHelpSpa,STR0125)  	//"de pre็o."
	
	AAdd(alPHelpEng,STR0113) 	//"C๓digo que identifica a publica็ใo"
	AAdd(alPHelpEng,STR0125)   	//"de pre็o."
	
	PutHelp("PAY_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 
	alPHelpPor	 := {} 
			
	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"03"							,;			//X3_ORDEM
		"AY_ITEM"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		4								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0073				   			,; 			//X3_TITULO //"Item"
		STR0073			   				,;  		//X3_TITSPA //"Item"
		STR0073					   		,;      	//X3_TITENG //"Item"
		STR0074	  						,;	   		//X3_DESCRIC //"Item da publica็ใo"
		STR0074  						,;			//X3_DESCSPA //"Item da publica็ใo"
		STR0074							,;			//X3_DESCENG //"Item da publica็ใo"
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
		""									})		//X3_PYME 
		             
	AADD(alPHelpPor,STR0075) //"Item de publica็ใo de pre็os."

	AAdd(alPHelpSpa,STR0075) //"Item de publica็ใo de pre็os."

	AAdd(alPHelpEng,STR0075) //"Item de publica็ใo de pre็os."

	PutHelp("PAY_ITEM",alPHelpPor,alPHelpEng,alPHelpSpa,.T.) 		
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"04"							,;			//X3_ORDEM
		"AY_PRODUTO"				   	,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		TamSX3("B1_COD")[1]				,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0076			   		   		,; 			//X3_TITULO //"Produto"
		STR0076			   		  		,;  		//X3_TITSPA //"Produto"
		STR0076					   		,;      	//X3_TITENG //"Produto"
		STR0077		  					,;	   		//X3_DESCRIC //"C๓digo do Produto"
		STR0077							,;			//X3_DESCSPA //"C๓digo do Produto"
		STR0077							,;			//X3_DESCENG //"C๓digo do Produto"
		""					   			,;			//X3_PICTURE
		'A325VALPRD()'					,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		"SB1AY"							,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservObr				   		,;			//X3_RESERV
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
		"030"							,;      	//X3_GRPSXG
		""								,;      	//X3_FOLDER
		""									})		//X3_PYME  	   
		          		          
	AADD(alPHelpPor,STR0126)	//"C๓digo do produto que comp๕e a publica"
	AADD(alPHelpPor,STR0127)	//"็ใo de pre็os."

	AAdd(alPHelpSpa,STR0126) 	//"C๓digo do produto que comp๕e a publica"
	AAdd(alPHelpSpa,STR0127) 	//"็ใo de pre็os."
	
	AAdd(alPHelpEng,STR0126) 	//"C๓digo do produto que comp๕e a publica"
	AAdd(alPHelpEng,STR0127)   	//"็ใo de pre็os."
	
	PutHelp("PAY_PRODUTO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAY"																 	,;			//X3_ARQUIVO
		"05"																		 	,;			//X3_ORDEM
		"AY_DESCRI"					   												 	,;			//X3_CAMPO
		"C"							   												 	,;			//X3_TIPO
		30							   												 	,;			//X3_TAMANHO
		0																			 	,;			//X3_DECIMAL
		STR0056			   		   												 		,; 	   		//X3_TITULO //"Descri็ใo"
		STR0056			   														 		,;  		//X3_TITSPA //"Descri็ใo"
		STR0056					   												 		,;      	//X3_TITENG //"Descri็ใo"
		STR0079		  												 					,;	   		//X3_DESCRIC //"Descri็ใo do Produto"
		STR0079		   												 					,;			//X3_DESCSPA //"Descri็ใo do Produto"
		STR0079													     					,;			//X3_DESCENG //"Descri็ใo do Produto"
		""					   		   												 	,;			//X3_PICTURE
		""						  	   												 	,;			//X3_VALID
		clUsadoObr																	 	,;			//X3_USADO
		"IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+SAY->AY_PRODUTO,'B1_DESC'),'')" 	,;			//X3_RELACAO
		""																				,;			//X3_F3
		0							   													,;			//X3_NIVEL
		clReservNao				   														,;			//X3_RESERV
		""																				,;			//X3_CHECK
		""																				,;      	//X3_TRIGGER
		""							  													,;      	//X3_PROPRI
		"S"							   													,;      	//X3_BROWSE
		"V"							   													,;			//X3_VISUAL
		"V"							   													,;      	//X3_CONTEXT
		""																				,;      	//X3_OBRIGAT
		""							  													,;			//X3_VLDUSER
		""							   													,;      	//X3_CBOX
		""							   													,;      	//X3_CBOXSPA
		""																				,;			//X3_CBOXENG
		""							  													,;      	//X3_PICTVAR
		""							   													,;			//X3_WHEN
		"POSICIONE('SB1',1,XFILIAL('SB1')+SAY->AY_PRODUTO,'B1_DESC')"			   		,;      	//X3_INIBRW
		""							   													,;      	//X3_GRPSXG
		""							   													,;      	//X3_FOLDER
		""																					})		//X3_PYME     
	    	     
	AADD(alPHelpPor,STR0128) //"Descri็ใo do produto que comp๕e a"
	AADD(alPHelpPor,STR0129) //"publica็ใo de pre็os."

	AAdd(alPHelpSpa,STR0128) //"Descri็ใo do produto que comp๕e a"
	AAdd(alPHelpSpa,STR0129) //"publica็ใo de pre็os."
	
	AAdd(alPHelpEng,STR0128) //"Descri็ใo do produto que comp๕e a"
	AAdd(alPHelpEng,STR0129) //"publica็ใo de pre็os."
	
	PutHelp("PAY_DESCRI",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)   
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"06"							,;			//X3_ORDEM
		"AY_PRCATU"					   	,;			//X3_CAMPO
		"N"								,;			//X3_TIPO
		14								,;			//X3_TAMANHO
		2								,;			//X3_DECIMAL
		STR0130			   				,; 			//X3_TITULO //"Prc. Atual"
		STR0130			   				,;  		//X3_TITSPA //"Prc. Atual"
		STR0130							,;      	//X3_TITENG //"Prc. Atual"
		STR0131		  					,;	   		//X3_DESCRIC //"Pre็o Atual"
		STR0131							,;			//X3_DESCSPA //"Pre็o Atual"
		STR0131							,;			//X3_DESCENG //"Pre็o Atual"
		"@E 999,999,999,999.99"			,;			//X3_PICTURE
		""						  		,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservNao				   		,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		""								,;      	//X3_PROPRI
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
		""									})		//X3_PYME     
	              
	AADD(alPHelpPor,STR0080) 	//"Pre็o atual para o produto."
	AAdd(alPHelpSpa ,STR0080)	//"Pre็o atual para o produto."
	AAdd(alPHelpEng ,STR0080) 	//"Pre็o atual para o produto."

	PutHelp("PAY_PRCATU",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAY"					,;			//X3_ARQUIVO
		"07"							,;			//X3_ORDEM
		"AY_PRCSUG"					   	,;			//X3_CAMPO
		"N"								,;			//X3_TIPO
		TamSX3("DA1_PRCVEN")[1]			,;			//X3_TAMANHO
		TamSX3("DA1_PRCVEN")[2]			,;			//X3_DECIMAL
		STR0081			   				,; 			//X3_TITULO //"Prc Sugerido"
		STR0081			   				,;  		//X3_TITSPA //"Prc Sugerido"
		STR0081							,;      	//X3_TITENG //"Prc Sugerido"
		STR0082	  						,;	   		//X3_DESCRIC //"Pre็o Sugerido"
		STR0082							,;			//X3_DESCSPA //"Pre็o Sugerido"
		STR0082							,;			//X3_DESCENG //"Pre็o Sugerido"
		PesqPict("DA1","DA1_PRCVEN")	,;			//X3_PICTURE
		""						  		,;			//X3_VALID
		clUsadoOpc						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservOpc				   		,;			//X3_RESERV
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
		          
	AADD(alPHelpPor,STR0132)	//"Pre็o sugerido para o produto conforme"
	AADD(alPHelpPor,STR0133)	//"planilha de forma็ใo de pre็os."

	AAdd(alPHelpSpa,STR0132) 	//"Pre็o sugerido para o produto conforme"
	AAdd(alPHelpSpa,STR0133)  	//"planilha de forma็ใo de pre็os."
	
	AAdd(alPHelpEng,STR0132) 	//"Pre็o sugerido para o produto conforme"
	AAdd(alPHelpEng,STR0133)   	//"planilha de forma็ใo de pre็os."
	
	PutHelp("PAY_PRCSUG",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 

	aAdd(alSX3,{"SAZ"					,;			//X3_ARQUIVO
		"01"							,;			//X3_ORDEM
		"AZ_FILIAL"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		FwSizeFilial()					,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0051			   				,; 			//X3_TITULO //"Filial"
		STR0051							,;  		//X3_TITSPA //"Filial"
		STR0051				   			,;      	//X3_TITENG //"Filial"
		STR0052    						,;	   		//X3_DESCRIC //"Filial de Controle"
		STR0052 		   				,;			//X3_DESCSPA //"Filial de Controle"
		STR0052 		   				,;			//X3_DESCENG //"Filial de Controle"
		""					   			,;			//X3_PICTURE
		""			  				 	,;			//X3_VALID
		""								,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		1								,;			//X3_NIVEL
		""						   		,;			//X3_RESERV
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
		
	aAdd(alSX3,{"SAZ"					,;			//X3_ARQUIVO
		"02"							,;			//X3_ORDEM
		"AZ_CODIGO"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		6								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0053			   				,; 			//X3_TITULO //"C๓digo"
		STR0053							,;  		//X3_TITSPA //"C๓digo"
		STR0053				   			,;      	//X3_TITENG //"C๓digo"
		STR0054    						,;	   		//X3_DESCRIC //"C๓digo da publica็ใo"
		STR0054  						,;			//X3_DESCSPA //"C๓digo da publica็ใo"
		STR0054  						,;			//X3_DESCENG //"C๓digo da publica็ใo"
		""					   			,;			//X3_PICTURE
		""			  				 	,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservObr					   	,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		""								,;      	//X3_PROPRI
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
		""									})		//X3_PYME
				  
	AADD(alPHelpPor,STR0134) //"C๓digo que identifica a publica็ใo de"
	AADD(alPHelpPor,STR0114) //"de pre็os."

	AAdd(alPHelpSpa,STR0134) //"C๓digo que identifica a publica็ใo de"
	AAdd(alPHelpSpa,STR0114) //"de pre็os."
	
	AAdd(alPHelpEng,STR0134) //"C๓digo que identifica a publica็ใo de"
	AAdd(alPHelpEng,STR0114) //"de pre็os."
	
	PutHelp("PAZ_CODIGO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAZ"					,;			//X3_ARQUIVO
		"03"							,;			//X3_ORDEM
		"AZ_CODFIL"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		FwSizeFilial()					,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0083			   				,; 			//X3_TITULO //"C๓d. Filial"
		STR0083							,;  		//X3_TITSPA //"C๓d. Filial"
		STR0083				   			,;      	//X3_TITENG //"C๓d. Filial"
		STR0084 		   				,;	   		//X3_DESCRIC //"C๓digo da Filial"
		STR0084 	   					,;			//X3_DESCSPA //"C๓digo da Filial"
		STR0084  	 					,;			//X3_DESCENG //"C๓digo da Filial"
		""					   	 		,;			//X3_PICTURE
		""			  				 	,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservObr					   	,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		""								,;      	//X3_PROPRI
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
		""									})		//X3_PYME
                                                   		
	AADD(alPHelpPor,STR0135) //"C๓digo da Filial que participa da"
	AADD(alPHelpPor,STR0136) //"publica็ใo."

	AAdd(alPHelpSpa,STR0135) //"C๓digo da Filial que participa da"
	AAdd(alPHelpSpa,STR0136) //"publica็ใo."
	
	AAdd(alPHelpEng,STR0135) //"C๓digo da Filial que participa da"
	AAdd(alPHelpEng,STR0136) //"publica็ใo."
	
	PutHelp("PAZ_CODFIL",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor	 := {} 
                                        
	aAdd(alSX3,{"SAZ"					,;			//X3_ARQUIVO
		"04"							,;			//X3_ORDEM
		"AZ_LOTE"				   		,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		18								,;			//X3_TAMANHO
		0				   				,;			//X3_DECIMAL
		STR0137							,; 			//X3_TITULO //"Lot.Gest.Prc"
		STR0137							,;  		//X3_TITSPA //"Lot.Gest.Prc"
		STR0137			   				,;      	//X3_TITENG //"Lot.Gest.Prc"
		STR0087		   					,;	   		//X3_DESCRIC //"Lote da Gestใo"
		STR0087 	   					,;			//X3_DESCSPA //"Lote da Gestใo"
		STR0087	  	 					,;			//X3_DESCENG //"Lote da Gestใo"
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
		""									})		//X3_PYME
		          
	AADD(alPHelpPor,STR0138) //"C๓digo do lote da Gestใo de Precifica็ใo "
	AADD(alPHelpPor,STR0139) //"para controle de efetiva็ใo."

	AAdd(alPHelpSpa,STR0138) //"C๓digo do lote da Gestใo de Precifica็ใo "
	AAdd(alPHelpSpa,STR0139) //"para controle de efetiva็ใo."
	
	AAdd(alPHelpEng,STR0138) //"C๓digo do lote da Gestใo de Precifica็ใo "
	AAdd(alPHelpEng,STR0139) //"para controle de efetiva็ใo."
	
	PutHelp("PAZ_LOTE",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)	
	alPHelpPor	 := {} 
	
	aAdd(alSX3,{"SAZ"					,;			//X3_ARQUIVO
		"05"							,;			//X3_ORDEM
		"AZ_EFETIVO"				   	,;			//X3_CAMPO
		"C"								,;			//X3_TIPO
		1								,;			//X3_TAMANHO
		0								,;			//X3_DECIMAL
		STR0140							,; 			//X3_TITULO //"Pub.Efetiva?"
		STR0140	   						,;  		//X3_TITSPA //"Pub.Efetiva?"
		STR0140							,;      	//X3_TITENG //"Pub.Efetiva?"
		STR0089	  		   				,;	   		//X3_DESCRIC //"Efetivado?"
		STR0089 	   	   				,;			//X3_DESCSPA //"Efetivado?"
		STR0089	  	 	   				,;			//X3_DESCENG //"Efetivado?"
		""					   	 		,;			//X3_PICTURE
		""			  				 	,;			//X3_VALID
		clUsadoObr						,;			//X3_USADO
		""							    ,;			//X3_RELACAO
		""								,;			//X3_F3
		0								,;			//X3_NIVEL
		clReservNao						,;			//X3_RESERV
		""								,;			//X3_CHECK
		""								,;      	//X3_TRIGGER
		""								,;      	//X3_PROPRI
		"S"								,;      	//X3_BROWSE
		"V"								,;			//X3_VISUAL
		"R"								,;      	//X3_CONTEXT
		""								,;      	//X3_OBRIGAT
		""								,;			//X3_VLDUSER
		"1=Sim;2=Nใo"					,;      	//X3_CBOX
		""								,;      	//X3_CBOXSPA
		""								,;			//X3_CBOXENG
		""								,;      	//X3_PICTVAR
		""								,;			//X3_WHEN
		""								,;      	//X3_INIBRW
		""								,;      	//X3_GRPSXG
		""								,;      	//X3_FOLDER
		""									})		//X3_PYME
		          
	AADD(alPHelpPor,STR0141) //"Indica se a publica็ใo jแ foi efetivada"
	AADD(alPHelpPor,STR0142) //"para esta filial."

	AAdd(alPHelpSpa,STR0141) //"Indica se a publica็ใo jแ foi efetivada"
	AAdd(alPHelpSpa,STR0142)  //"para esta filial."
	
	AAdd(alPHelpEng,STR0141) //"Indica se a publica็ใo jแ foi efetivada"
	AAdd(alPHelpEng,STR0142) //"para esta filial."
	
	PutHelp("PAZ_EFETIVO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)	
	
					                                                  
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
			Else
			
				If !( alSX3[nlI,1]$cAlias )
					cAlias += alSX3[nlI,1] + "/"
					aAdd( alArqUpd, alSX3[nlI,1] )
				EndIf 		
			
				RecLock( "SX3", .F. ) 
				
				FieldPut( FieldPos( alEstrut[05] ), alSX3[nlI,05] )	
				FieldPut( FieldPos( alEstrut[06] ), alSX3[nlI,06] )
				FieldPut( FieldPos( alEstrut[07] ), alSX3[nlI,07] )	
				FieldPut( FieldPos( alEstrut[08] ), alSX3[nlI,08] )	
				FieldPut( FieldPos( alEstrut[09] ), alSX3[nlI,09] )
				FieldPut( FieldPos( alEstrut[10] ), alSX3[nlI,10] )				
				FieldPut( FieldPos( alEstrut[11] ), alSX3[nlI,11] )	
				FieldPut( FieldPos( alEstrut[12] ), alSX3[nlI,12] )
				FieldPut( FieldPos( alEstrut[13] ), alSX3[nlI,13] )	
				FieldPut( FieldPos( alEstrut[14] ), alSX3[nlI,14] )		
				FieldPut( FieldPos( alEstrut[15] ), alSX3[nlI,15] )	
				FieldPut( FieldPos( alEstrut[19] ), alSX3[nlI,19] )
				FieldPut( FieldPos( alEstrut[23] ), alSX3[nlI,23] )				
				FieldPut( FieldPos( alEstrut[34] ), alSX3[nlI,34] )
				
			Endif
			
			MsUnLock()
			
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
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
	
	aAdd(alSix,{"SAX"								,;  	//INDICE
				"1"									,;  	//ORDEM
				"AX_FILIAL+AX_CODIGO"				,;		//CHAVE
				STR0091								,;  	//DESCRICAO //"Filial + Publica็ใo"
				STR0091								,; 		//DESCSPA //"Filial + Publica็ใo"
				STR0091								,; 		//DESCENG //"Filial + Publica็ใo"
				""									,; 		//PROPRI
				""									,;  	//F3
				""									,;  	//NICKNAME
				"S"										}) 	//SHOWPESQ
				
	aAdd(alSix,{"SAY"								,;  	//INDICE
				"1"									,;  	//ORDEM
				"AY_FILIAL+AY_CODIGO+AY_PRODUTO"	,;		//CHAVE
				STR0092	   							,;  	//DESCRICAO //"Filial + Publica็ใo + Item"
				STR0092								,; 		//DESCSPA //"Filial + Publica็ใo + Item"
				STR0092								,; 		//DESCENG //"Filial + Publica็ใo + Item"
				""									,; 		//PROPRI
				""									,;  	//F3
				""									,;  	//NICKNAME
				"S"										}) 	//SHOWPESQ

	aAdd(alSix,{"SAZ"								,;  	//INDICE
				"1"									,;  	//ORDEM
				"AZ_FILIAL+AZ_CODIGO+AZ_CODFIL"		,;		//CHAVE
				STR0093								,;  	//DESCRICAO //"Filial + Publica็ใo + Cod. Filial"
				STR0093								,; 		//DESCSPA //"Filial + Publica็ใo + Cod. Filial"
				STR0093								,; 		//DESCENG //"Filial + Publica็ใo + Cod. Filial"
				""									,; 		//PROPRI
				""									,;  	//F3
				""									,;  	//NICKNAME
				"S"										}) 	//SHOWPESQ								
				
	aAdd(alSix,{"SAZ"								,;  	//INDICE
				"2"									,;  	//ORDEM
				"AZ_FILIAL+AZ_CODFIL+AZ_LOTE"		,;		//CHAVE
				STR0144								,;  	//DESCRICAO //Filial + Cod. Filial + Lote 
				STR0144								,; 		//DESCSPA //Filial + Cod. Filial + Lote 
				STR0144								,; 		//DESCENG //Filial + Cod. Filial + Lote 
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAtuSXB()	     บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Consulta(SXB)				                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
	
	aAdd(alSXB,{"SB1AY"				   				,;    		//XB_ALIAS
				"1"					   				,;         	//XB_TIPO
				"01"				   				,;          //XB_SEQ
				"DB"				   				,;	     	//XB_COLUNA
				STR0076 			   				,;	  	  	//XB_DESCRI 	//"Produto"
				STR0076	  		  					,;	  	  	//XB_DESCSPA 	//"Producto"
				STR0076	   		   					,;       	//XB_DESCENG 	//"Product"
				"SB1" 								,;          //XB_CONTEM
				""						   				})	  	//XB_WCONTEM
				
	aAdd(alSXB,{"SB1AY"								,;    		//XB_ALIAS
				"2"					  				,;         	//XB_TIPO
				"01"				  				,;          //XB_SEQ
				"01"				   				,;	     	//XB_COLUNA
				STR0053   			   				,;	  	  	//XB_DESCRI //"C๓digo"
				STR0053   							,;	  	  	//XB_DESCSPA //"C๓digo"
				STR0053								,;       	//XB_DESCENG //"C๓digo"
				"" 									,;          //XB_CONTEM
				""						   				})	  	//XB_WCONTEM

	aAdd(alSXB,{"SB1AY"								,;    		//XB_ALIAS
				"4"					  				,;         	//XB_TIPO
				"01"				  				,;          //XB_SEQ
				"01"				   				,;	     	//XB_COLUNA
				STR0053								,;	  	  	//XB_DESCRI //"C๓digo"
				STR0053                             ,;	  	  	//XB_DESCSPA //"C๓digo"
				STR0053                       	    ,;       	//XB_DESCENG //"C๓digo"
				"B1_COD" 		  					,;          //XB_CONTEM
				""						   				})	  	//XB_WCONTEM

	aAdd(alSXB,{"SB1AY"								,;    		//XB_ALIAS
				"4"					  				,;         	//XB_TIPO
				"01"				  				,;          //XB_SEQ
				"02"				   				,;	     	//XB_COLUNA
				STR0056              	          	,;	  	  	//XB_DESCRI //"Descri็ใo"
				STR0056              	            ,;	  	  	//XB_DESCSPA //"Descri็ใo"
				STR0056              	            ,;       	//XB_DESCENG //"Descri็ใo"
				"B1_DESC" 		  					,;          //XB_CONTEM
				""						   				})	  	//XB_WCONTEM	

	aAdd(alSXB,{"SB1AY"								,;    		//XB_ALIAS
				"5"					  				,;         	//XB_TIPO
				"01"				  				,;          //XB_SEQ
				""				   			   		,;	     	//XB_COLUNA
				""      	             		    ,;	  	  	//XB_DESCRI
				""		                       		,;	  	  	//XB_DESCSPA
				""          			         	,;       	//XB_DESCENG
				"SB1->B1_COD" 		  				,;          //XB_CONTEM
				""						   				})	  	//XB_WCONTEM				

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MyOpenSM0Ex   บAutor  ณMICROSIGA	          บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a abertura do SM0 exclusivo    		   				   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UpDate                                                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
		Aviso( STR0100, STR0101, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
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
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function MENUEIC()

	Local alMenuInc := {}
	Local clRet     := ""

	If AjustaMenu(alMenuInc,"SIGALOJA")
		clRet := STR0102 + CRLF //"O menu do m๓dulo SIGALOJA foi atualizado."
	Else
		clRet := STR0103 + CRLF //"Nใo foi necessแrio atualizar o menu m๓dulo SIGALOJA."
	Endif
	
Return clRet 

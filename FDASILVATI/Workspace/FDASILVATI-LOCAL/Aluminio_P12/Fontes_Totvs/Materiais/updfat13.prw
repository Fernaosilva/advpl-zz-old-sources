#INCLUDE "UPDFAT13.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ    UPDFAT13	 บ Autor ณ 	 Vendas Clientes  บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUpdate(SXB, SX1) Ref. Relatorio Historico de alteracoes de precosบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณUpDate Protheus - SigaLoja                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
User Function UPDFAT13()
Local clMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil                                               

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionแrios de dados para a "
clMsg += STR0002 //"implementa็ใo do relat๓rio de Hist๓rico de altera็๕es de pre็os.       "

oMainWnd := MSDIALOG():Create()
oMainWnd:cName 		:= "oMainWnd"
oMainWnd:cCaption 	:= STR0003 //"Implementando Configurador do relat๓rio de altera็๕es de pre็os."
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit 		:= {|| If( Aviso( STR0004, clMsg, {STR0005, STR0006}, 2 ) == 2 , ( Processa({|lEnd| FProc(@lEnd)} , STR0004 ) , oMainWnd:End() ), ( MsgAlert( STR0007 ), oMainWnd:End() ) ) } //"Atualizador de Base"###"Cancelar"###"Prosseguir"###"Atualizador de Base"###"Opera็ใo cancelada!" //"Atualizador de Base"###"Cancelar"###"Prosseguir"###"Atualizador de Base"###"Opera็ใo cancelada!"

oMainWnd:Activate()
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FProc(lEnd) 	 บAutor  ณ Vendas Clientes    บ Data ณ  11/08/10   บฑฑ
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
IncProc(STR0009) 	 //"Verificando integridade dos dicionแrios...."
Conout(STR0009) 	 //"Verificando integridade dos dicionแrios...."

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
			clTexto += STR0010+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)  //"Empresa : "
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de arquivos.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ProcRegua(nlI)
			IncProc(STR0010+SM0->M0_CODIGO+SM0->M0_NOME)			  //"Empresa : "
	
	        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de perguntas.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0011)  //"Inํcio - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0011)			  //"Inํcio - Analisando Dicionario de Perguntas..."
			clTexto += STR0012+CHR(13)+CHR(10)   //"Analisando Dicionario de Perguntas..."
			
			AtuSX1() 
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0013)  //"Fim - Analisando Dicionario de Perguntas..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0013)  //"Fim - Analisando Dicionario de Perguntas..."
	
			RpcClearEnv()
			If !( llOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nlI 
			   
		If llOpen                                                                                      
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0014 )  //"Atualiza็ใo Concluํda."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0014 )  //"Atualiza็ใo Concluํda."
			
			clTexto := STR0015+CHR(13)+CHR(10)+clTexto  //"Log da Atualiza็ใo "
			__clFileLog := MemoWrite(Criatrab(,.f.)+".LOG",clTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL  //"Atualizacao Concluํda."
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
                 
aAdd(alPHelpPor,STR0017) //"C๓digo identificador do Grupo de Filiais"

aAdd(alHelpEng,STR0017)  	 //"C๓digo identificador do Grupo de Filiais"

aAdd(alHelpSpa,STR0017)  //"C๓digo identificador do Grupo de Filiais"
 
aAdd(alSX1,{"MATR325" 	,;		//X1_GRUPO
 	"01"				,;		//X1_ORDEM
 	STR0018	,;		//X1_PERGUNT  //"Grupo de Filiais"
 	STR0018	,;		//X1_PERSPA  //"Grupo de Filiais"
 	STR0018	,;		//X1_PERENG  //"Grupo de Filiais"
  	"MV_CH1"			,;		//X1_VARIAVL
   	"C"					,;		//X1_TIPO
   	3					,;		//X1_TAMANHO
   	0					,;		//X1_DECIMAL
   	0					,;		//X1_PRESEL
   	"G"					,;		//X1_GSC
   	""					,;		//X1_VALID
   	"SAU"				,;		//X1_F3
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
alHelpEng 	:= {}	 
alHelpSpa 	:= {}	 

aAdd(alPHelpPor,STR0019)  //"C๓digo da Categoria de Produtos"
aAdd(alHelpEng,STR0019)   //"C๓digo da Categoria de Produtos"
aAdd(alHelpSpa,STR0019)   //"C๓digo da Categoria de Produtos"
		 	   		
aAdd(alSX1,{"MATR325" 	,;		//X1_GRUPO
 	"02"				,;		//X1_ORDEM
 	STR0020,;	//X1_PERGUNT  //"Categoria de Produtos"
 	STR0020,;	//X1_PERSPA  //"Categoria de Produtos"
 	STR0020,;	//X1_PERENG  //"Categoria de Produtos"
	"MV_CH2"			,;		//X1_VARIAVL		   		
 	"C"					,;		//X1_TIPO
  	6					,;		//X1_TAMANHO
   	0					,;		//X1_DECIMAL
   	0					,;		//X1_PRESEL
   	"G"					,;		//X1_GSC
   	""					,;		//X1_VALID
   	"ACU"				,;		//X1_F3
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
   	""						})	//X1_HELP		   		

alPHelpPor 	:= {}	 
alHelpEng 	:= {}	 
alHelpSpa 	:= {}	 

aAdd(alPHelpPor,STR0021)  //"C๓digo de Produto"
aAdd(alHelpEng,STR0021)   //"C๓digo de Produto"
aAdd(alHelpSpa,STR0021)   //"C๓digo de Produto"
		 	   		
aAdd(alSX1,{"MATR325" 	,;		//X1_GRUPO
 	"03"				,;		//X1_ORDEM
 	STR0021 ,;  	//X1_PERGUNT  //"C๓digo de Produto"
 	STR0021 ,;  	//X1_PERSPA  //"C๓digo de Produto"
 	STR0021 ,;	    //X1_PERENG  //"C๓digo de Produto"
	"MV_CH3"			,;		//X1_VARIAVL		   		
 	"C"					,;		//X1_TIPO
  	15					,;		//X1_TAMANHO
   	0					,;		//X1_DECIMAL
   	0					,;		//X1_PRESEL
   	"G"					,;		//X1_GSC
   	""					,;		//X1_VALID
   	"SB1"					,;		//X1_F3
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
   	""						})	//X1_HELP		   		

alPHelpPor 	:= {}	 
alHelpEng 	:= {}	 
alHelpSpa 	:= {}	 

aAdd(alPHelpPor,STR0022)  //"Data de Vigencia"
aAdd(alHelpEng,STR0022)   //"Data de Vigencia"
aAdd(alHelpSpa,STR0022)   //"Data de Vigencia"
		 	   		
aAdd(alSX1,{"MATR325" 	,;		//X1_GRUPO
 	"04"				,;		//X1_ORDEM
 	STR0023		,;		//X1_PERGUNT  //"Data Vigencia"
 	STR0023		,; 		//X1_PERSPA  //"Data Vigencia"
 	STR0023		,; 		//X1_PERENG  //"Data Vigencia"
	"MV_CH4"			,;		//X1_VARIAVL		   		
 	"D"					,;		//X1_TIPO
  	8					,;		//X1_TAMANHO
   	0					,;		//X1_DECIMAL
   	0					,;		//X1_PRESEL
   	"G"					,;		//X1_GSC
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

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MyOpenSM0Ex   บAutor  ณ  Vendas Clientes   บ Data ณ  11/08/10   บฑฑ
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
	Aviso( STR0024, STR0025, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf
	
Return(llOpen)

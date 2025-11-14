#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 1   
 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA45
Cria campos na tabela TED para a sustituição de campos. 

@author Guilherme Freudenburg	
@since 23/03/2015
@return
/*/ 
//---------------------------------------------------------------------
User Function UPDSGA45()
	
	Local cModulo := "SGA" //Modulo utilizado.
	Local bPrepar := {|| fUpdIni() } //Função inicial.
	Local nVersao := UPDVERSAO //Versão do programa.
	Local bFinish := {|| UPDSGA45FIM()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteração do dicionario.

@author Guilherme Freudenburg	
@since 23/03/2015
@return
/*/ 
//---------------------------------------------------------------------
Static Function fUpdIni()

	//--------------------  
	//- PREPARANDO SX2   -
	//--------------------
	aSX2 := {} //Tabela utilizada.
	aAdd(aSX2,{"TED"})
	    
	//------------------
	//- PREPARANDO SX3 -
	//------------------ 
	aSX3:={}
	aAdd(aSX3,{'TED',Nil,'TED_CAUTGE','C',24,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0665,STR0665,STR0665,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		STR0665,STR0665,STR0665,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'999999999999999999999.99',;//Picture
		'SGAA690VAL(M->TED_CAUTGE)',;//Valid
		X3_EMUSO_USADO,;//Usado   
		'',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger 
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','SGAA690WHEN("TED_AUTGER")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	      
	       
	aAdd(aSX3,{	'TED',Nil,'TED_CREDPU','C',24,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0666,STR0666,STR0666,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		STR0666,STR0666,STR0666,;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'999999999999999999999.99',;//Picture
		'SGAA690VAL(M->TED_CREDPU)',;//Valid
		X3_EMUSO_USADO,;//Usado    	 
		'',;//Relacao   
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger  
		'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat  
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','SGAA690WHEN("TED_REDPUB")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
						
	      
	//--------------------------  
	//- PREPARANDO aSx3Alter   -   
	//--------------------------
	aSx3Alter := {} //Alterações feitas.
	aAdd(aSx3Alter,{"TED","TED_AUTGER","X3_USADO",X3_NAOUSADO_RESERV})
	aAdd(aSx3Alter,{"TED","TED_REDPUB","X3_USADO",X3_NAOUSADO_RESERV})
	   
	//---------------------------  
	//- PREPARANDO HELP         - 
	//---------------------------      
	aHelp := {} 
	aAdd(aHelp,{"TED_CAUTGE",STR0844}) //"Auto-Ger. % da Fonte Energética."
	aAdd(aHelp,{"TED_CREDPU",STR0845}) //"Rede Pública % da Fonte Energética."
   
Return  
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA45FIM
Transfere os valores dos campos Numericos para os Caracteres. 

@author Guilherme Freudenburg	
@since 23/03/2015  
@return
/*/ 
//---------------------------------------------------------------------
Function UPDSGA45FIM()
 
Local cVarAUT	:= "" //Recebe o valor do campo
Local cVarRED	:= "" //Recebe o valor do campo
Local nPosAUT	:= 0 //Identifica a quantidade de numeros inteiros
Local nPosRED	:= 0 //Identifica a quantidade de numeros inteiros
Local cVarAux	:= "" //Recebe os numeros inteiros
Local cVarRux	:= "" //Recebe os numeros inteiros
Local cVarAux2 := "" //Recebe os numeros decimais
Local cVarRux2 := "" //Recebe os numeros decimais 
  
//Variaveis de tamanho.
Local nTamCAUTGE := TamSX3("TED_CAUTGE")[1] //Verifica o tamanho do campo 
Local nTamCREDPU := TamSX3("TED_CREDPU")[1] //Verifica o tamanho do campo 

dbSelectArea("TED") 
DbGoTop() 
   
While TED->(!Eof())

	cVarAUT:= cValTochar(TED->TED_AUTGER)
	cVarRED:= cValTochar(TED->TED_REDPUB)
	  
	nPosAUT:= At(".",cValToChar(TED->TED_AUTGER))//Verifica em qual posição foi gravado os valores decimais
	nPosRED:= At(".",cValToChar(TED->TED_REDPUB))//Verifica em qual posição foi gravado os valores decimais
	
	cVarAux:= SubStr(cVarAUT,1,If(nPosAUT==0,Len(cVarAUT),nPosAUT))
	cVarRux:= SubStr(cVarRED,1,If(nPosRED==0,Len(cVarRED),nPosRED))
	  
	cVarAux2:= SubStr(cVarAUT,If(nPosAUT==0,Len(cVarAUT),nPosAUT)+1,If(nPosAUT==0,Len(cVarAUT),nPosAUT)+2)    
	cVarRux2:= SubStr(cVarRED,If(nPosRED==0,Len(cVarRED),nPosRED)+1,If(nPosRED==0,Len(cVarRED),nPosRED)+2)   
	  
	cVarAUT:= Alltrim(cVarAux) + If(nPosAUT==0,"." ,"") + Alltrim(cVarAux2) + Replicate("0",2 - Len(Alltrim(cVarAux2)))  
	cVarRED:= Alltrim(cVarRux) + If(nPosRED==0,"." ,"") + Alltrim(cVarRux2) + Replicate("0",2 - Len(Alltrim(cVarRux2)))
	
	RecLock("TED",.F.)
	If !Empty(Val(cVarAUT)) .And. Empty(Val(TED->TED_CAUTGE))//Verifica se já não esta preenchido o campo
		TED->TED_CAUTGE:= Padl(cValToChar(cVarAUT),nTamCAUTGE)
	Endif 
	If !Empty(Val(cVarAUT)) .And. Empty(Val(TED->TED_CREDPU))//Verifica se o campo não esta preenchido
		TED->TED_CREDPU:= Padl(cValToChar(cVarRED),nTamCREDPU)  
	Endif     
	MsUnLock()       
	TED->(dbSkip())  
End
  
Return 

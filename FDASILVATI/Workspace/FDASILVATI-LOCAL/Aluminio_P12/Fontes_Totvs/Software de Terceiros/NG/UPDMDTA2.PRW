#INCLUDE "UPDMDTCH2.CH"
#Include "Protheus.ch"
#define UPDVERSAO 2 
 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA2
Cria campos na tabela TM0 Ficha Médica.

@author Guilherme Freudenburg
@since 27/05/2014  
/*/
//---------------------------------------------------------------------
User Function UPDMDTA2() 
   
	Local cModulo := "MDT"  
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO 
	Local bFinish := {||fMDTA2FIM()}  

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)   
 
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.   

@author Guilherme Freudenburg
@since 27/05/2014
/*/
//--------------------------------------------------------------------- 
Static Function fUpdIni()
 
	aSX2 := {} 
	aSX3 := {} 
	aSX3Alter:={}
	aSX7 := {} 
  
//------------------------------------------------- 
// -- Preparando o SX2
//------------------------------------------------- 
	aAdd(aSX2, {"TM0"})   

//-------------------------------------------------   
// -- Inclusão de SX3  
//------------------------------------------------- 

	aAdd(aSX3,{	'TM0',Nil,'TM0_CCDESC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0117,STR0117,STR0117,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"#"Descrição"#"Descrição"
					STR0118,STR0118,STR0118,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição Centro de Custo"
					'@!',;//Picture
					'NaoVazio()',;//Valid  
					X3_EMUSO_USADO,;//Usado 
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','N',;//Propri,Browse,Visual,Context,Obrigat  
					'',;	//VldUser  
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TM0',Nil,'TM0_DESCFUN','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais 
					STR0117,STR0117,STR0117,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"##"Descrição"##"Descrição"
					STR0119,STR0119,STR0119,;// Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição Função"
					'@!',;//Picture
					'NaoVazio()',;//Valid 
					X3_EMUSO_USADO,;//Usado    
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','N',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser 
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	

//------------------------------------------------- 
// -- Inclusao de Helps  
//-------------------------------------------------  
aAdd(aHelp,{"TM0_CCDESC"	 ,STR0120	}) //"Descrição do Centro de Custo."
aAdd(aHelp,{"TM0_DESCFU" ,STR0121	}) // "Descrição da Função."	
  
//-------------------------------------------------      
// -- Inclusao de SX7 - gatilhos 
//-------------------------------------------------  
 aAdd( aSx7, { "TM0_CC"		, "001", "CTT->CTT_DESC01"	, "TM0_CCDESC"	, "P", "S", "CTT", 1, "xFilial('CTT')+M->TM0_CC"	, "", "S" }	)  
 aAdd( aSx7, { "TM0_CODFUN"	, "001", "SRJ->RJ_DESC"		, "TM0_DESCFUN"	, "P", "S", "SRJ", 1, "xFilial('SRJ')+M->TM0_CODFUN"	, "", "S" }	)  

//-------------------------------------------------
// -- Alteração de SX3   
//-------------------------------------------------    
aSX3Alter := {}
         
aAdd(aSX3Alter,{"TM0","TM0_CC"		,"X3_TRIGGER"	,"S"})  
aAdd(aSX3Alter,{"TM0","TM0_CODFUN"	,"X3_TRIGGER"	,"S"})
     
Return 
   
//---------------------------------------------------------------------  
/*/{Protheus.doc} fMDTA2FIM
Função de final do UPDATE, ordena os campos e concatena TM0.

@author Guilherme Freudenburg
@since 28/05/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Function fMDTA2FIM()

NGSX3ORDER("TM0_CCDESC","TM0","TM0_CC")
NGSX3ORDER("TM0_DESCFUN","TM0","TM0_CODFUN")

Return .T.
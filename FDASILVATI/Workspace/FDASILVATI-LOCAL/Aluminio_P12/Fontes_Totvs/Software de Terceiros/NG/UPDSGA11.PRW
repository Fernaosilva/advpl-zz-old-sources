#include "Protheus.ch"
#INCLUDE "UPDSGACH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA11
Alterações na rotina de Monitoramento:
Foram adicionados os campos "Laboratório" e "Nome Lab.", que será a sugestão 
para a rotina de "Resultados", quando a origem for "Laboratório".

@author Marcos Wagner Junior
@since 11/01/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA11()

	Local cModulo := "SGA"
	Local bPrepar := { | | fSGA01INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA01INI
Define as mudancas a serem feitas nos dicionarios

@author Marcos Wagner Junior
@since 11/01/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGA01INI()
	//Define tamanho de campos
	Local nTamLab	:= TAMSX3("A2_COD")[1]

	***************************************************
	// -- Alteracao do SX2
	***************************************************
	aSX2 := {}

	aAdd(aSX2,{"TCH",Nil,,,,,"TCH_FILIAL+TCH_ANALIS+DTOS(TCH_DTCOLE)+TCH_HRCOLE+TCH_CODCRI+TCH_FORNEC"})
	aAdd(aSX2,{"TCE"})

	***************************************************
	// -- Alteracao do SIX
	***************************************************
	aSix := {}

	aAdd(aSix,{"TCH","1","TCH_FILIAL+TCH_ANALIS+DTOS(TCH_DTCOLE)+TCH_HRCOLE+TCH_CODCRI+TCH_FORNEC",;
												STR0450,; //"Analise + Dt. Coleta + Hr. Coleta + Criterio + Laboratorio"
												STR0450,; //"Analise + Dt. Coleta + Hr. Coleta + Criterio + Laboratorio"
												STR0450,"S","S"}) //"Analise + Dt. Coleta + Hr. Coleta + Criterio + Laboratorio"

	***************************************************
	// -- Alteracao do SX3
	***************************************************
	aSX3 := {}

	//-----------------------------------//
	//TCE - MONITORAMENTO X CRITERIOS    //
	//-----------------------------------//

	aAdd(aSX3,{	'TCE',Nil,'TCE_CODLAB','C',nTamLab,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0451,STR0451,STR0451,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Laboratório"###"Laboratório"###"Laboratório"
					STR0452,STR0452,STR0452,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Código do Laboratório"###"Código do Laboratório"###"Código do Laboratório"
					'@!',;//Picture
					'ExistCpo("SA2",M->TCE_CODLAB)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SA2',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','001','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TCE',Nil,'TCE_NOMLAB','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0453,STR0453,STR0453,; //Tit. Port.,Tit.Esp.,Tit.Ing.     //"Nome Lab."###"Nome Lab."###"Nome Lab."
					STR0454,STR0454,STR0454,;//Desc. Port.,Desc.Esp.,Desc.Ing.   //"Nome do Laboratório"###"Nome do Laboratório"###"Nome do Laboratório"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SA2->(VDISP(TCE->TCE_CODLAB,"A2_NOME"))',;
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','Posicione("SA2",1,xFilial("SA2")+TCE->TCE_CODLAB,"A2_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	***************************************************
	// -- Alteracao do SX7
	***************************************************
	aSX7 := {}

	aAdd(aSX7,{'TCE_CODLAB','001','SA2->A2_NOME','TCE_NOMLAB','P','S','SA2', 1,'xFilial("SA2")+M->TCE_CODLAB','','S'})

	***************************************************
	// -- Inclusao de Helps
	***************************************************
	aHelp := {}
	aAdd(aHelp,{'TCE_CODLAB'	,STR0452	}) //"Código do Laboratório"
	aAdd(aHelp,{'TCE_NOMLAB'	,STR0454	}) //"Nome do Laboratório"

Return .T.
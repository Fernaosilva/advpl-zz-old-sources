#INCLUDE "UPDSGACH1.CH"
#Include "Protheus.ch"

#define UPDVERSAO nVersao
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA47
Inclusão de campos de descrição para tabela TCH - Medições Executadas 

@author  Gabriel Augusto Werlich
@since   03/08/2015
@version P11
@return  
/*/
//---------------------------------------------------------------------
User Function UPDSGA47()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA47INI() }
	Local bFinish := {|| fSGA47FIN() }
	Local nVersao := 1

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA47INI
Funcao que carrega variaveis para inclusão de dados no dicionario. 

@author  Gabriel Augusto Werlich
@since   03/08/2015
@version P11
/*/
//---------------------------------------------------------------------
Static Function UPDSGA47INI()

	aSX2 := {}
	aSX3 	  := {}
	aHelp	  := {}
	
	aAdd(aSX2,{"TCH"})

	aAdd(aSX3,{"TCH",Nil,"TCH_DESFOR","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Descrição"
				STR0330,STR0330,STR0330,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Descrição do Laboratório"
				"@!",;									//Picture
				,;										//Valid
				X3_EMUSO_USADO,;						//Usado
				"IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+TCH->TCH_FORNEC,'A2_NOME'),'')",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;			//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TCH",Nil,"TCH_DESFON","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Descrição"
				STR0331,STR0331,STR0331,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Descrição da Fonte"
				"@!",;									//Picture
				,;										//Valid
				X3_EMUSO_USADO,;						//Usado
				"IF(!INCLUI,POSICIONE('TCB',1,XFILIAL('TCB')+TCH->TCH_FONTE,'TCB_DESCRI'),'')",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;		//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TCH",Nil,"TCH_DESGRU","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Descrição"
				STR0332,STR0332,STR0332,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Descrição do Grupo"
				"@!",;									//Picture
				,;										//Valid
				X3_EMUSO_USADO,;						//Usado
				"IF(!INCLUI,POSICIONE('TCA',1,XFILIAL('TCA')+TCH->TCH_GRUPO,'TCA_DESCRI'),'')",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;		//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TCH",Nil,"TCH_DESMON","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Descrição"
				STR0333,STR0333,STR0333,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Descrição do Monitoramento"
				"@!",;									//Picture
				,;										//Valid
				X3_EMUSO_USADO,;						//Usado
				"IF(!INCLUI,POSICIONE('TCD',1,XFILIAL('TCD')+TCH->TCH_MONIT,'TCD_DESCRI'),'')",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;		//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TCH_DESFOR",STR0330}) //"Descrição do Laboratório"
	aAdd(aHelp,{"TCH_DESFON",STR0331}) //"Descrição da Fonte"
	aAdd(aHelp,{"TCH_DESGRU",STR0332}) //"Descrição do Grupo"
	aAdd(aHelp,{"TCH_DESMON",STR0333}) //"Descrição do Monitoramento"
			
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA47FIN
Altera a ordem dos campos de descrição de acordo com os respectivos 
campos de código.
@author  Gabriel Augusto Werlich
@since   03/08/2015
@version P11
/*/
//---------------------------------------------------------------------
Static Function fSGA47FIN()

	NGSX3ORDER("TCH_FORNEC","TCH","TCH_DESFOR",,.F.)
	NGSX3ORDER("TCH_FONTE","TCH","TCH_DESFON",,.F.)
	NGSX3ORDER("TCH_GRUPO","TCH","TCH_DESGRU",,.F.)
	NGSX3ORDER("TCH_MONIT","TCH","TCH_DESMON",,.F.)

Return
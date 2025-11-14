#Include "Protheus.ch"             
#include "UPDSGACH.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA13
Update que cria os campos TA8_OBJETI, TAB_CODOBJ,TAB_NOMOBJ, 
TAO_CODOBJ e TAO_NOMOBJ  

@author Thiago Henrique dos Santos
@since 16/01/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA13()

	Local cModulo := "SGA"
	Local bPrepar := {|| fGAB01Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fGAB01Fim() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Ini
ณFuncao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 16/01/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Ini()

	aSX3 := {}
	aHelp := {} 
	aSX9  := {}



	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ

/////////
/* TA8 */
/////////
				
	aAdd(aSX3,{"TA8",Nil,"TA8_OBJETI","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0439,STR0439,STR0439,;	//Tit. Port.,Tit.Esp.,Tit.Ing.
				STR0440,STR0440,STR0440,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;								//Picture
				'Pertence("12")',;	//Valid
				X3_EMUSO_USADO,;					//Usado
				"",;								//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;	//Propri,Browse,Visual,Context,Obrigat
				"",;								//VldUser
				"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;							//Box Port.,Box Esp.,Box Ing.
				"","","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
/////////
/* TAB */
/////////

				
	aAdd(aSX3,{"TAB",Nil,"TAB_CODOBJ","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0442,STR0442,STR0442,;		//Tit. Port.,Tit.Esp.,Tit.Ing.
				STR0443,STR0443,STR0443,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;								//Picture
				'SG110VLDOB(M->TAB_CODOBJ)',;	//Valid
				X3_EMUSO_USADO,;					//Usado
				"",;								//Relacao
				"TBH",1,X3_USADO_RESERV,"","",;	//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;	//Propri,Browse,Visual,Context,Obrigat
				"",;								//VldUser
				"","","",;							//Box Port.,Box Esp.,Box Ing.
				"","","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TAB",Nil,"TAB_NOMOBJ","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,;		//Tit. Port.,Tit.Esp.,Tit.Ing.
				STR0444,STR0444,STR0444,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;								//Picture
				"",;	//Valid
				X3_EMUSO_USADO,;					//Usado
				"",;								//Relacao
				"",1,X3_USADO_RESERV,"","",;	//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V","",;	//Propri,Browse,Visual,Context,Obrigat
				"",;								//VldUser
				"","","",;							//Box Port.,Box Esp.,Box Ing.
				"","","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
/////////
/* TAO */
/////////

	aAdd(aSX3,{"TAO",Nil,"TAO_CODOBJ","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0442,STR0442,STR0442,;		//Tit. Port.,Tit.Esp.,Tit.Ing.
				STR0443,STR0443,STR0443,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;								//Picture
				'SG110VLDOB(M->TAO_CODOBJ)',;	//Valid
				X3_EMUSO_USADO,;					//Usado
				"",;								//Relacao
				"TBH",1,X3_USADO_RESERV,"","",;	//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;	//Propri,Browse,Visual,Context,Obrigat
				"",;								//VldUser
				"","","",;							//Box Port.,Box Esp.,Box Ing.
				"","","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TAO",Nil,"TAO_NOMOBJ","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,;		//Tit. Port.,Tit.Esp.,Tit.Ing.
				STR0444,STR0444,STR0444,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;								//Picture
				"",;	//Valid
				X3_EMUSO_USADO,;					//Usado
				"",;								//Relacao
				"",1,X3_USADO_RESERV,"","",;	//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V","",;	//Propri,Browse,Visual,Context,Obrigat
				"",;								//VldUser
				"","","",;							//Box Port.,Box Esp.,Box Ing.
				"","","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	//ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ	
	aAdd(aHelp,{"TA8_OBJETI",STR0441})
	
	aAdd(aHelp,{"TAB_CODOBJ",STR0443})
	aAdd(aHelp,{"TAB_NOMOBJ",STR0444})
	
	aAdd(aHelp,{"TAO_CODOBJ",STR0443})
	aAdd(aHelp,{"TAO_NOMOBJ",STR0444})      
	
	//ษอออออออออออออออป
	//บPREPARANDO SX9 บ            	
	//ศอออออออออออออออผ
	
	aADD(aSX9, {"TBH","   ","TAB","TBH_CODOBJ"	,"TAB_CODOBJ" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TBH","   ","TAO","TAO_CODOBJ"	,"TAO_CODOBJ" ,"S","1","N"," ","S","S"})

	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Fim
Define as mudancas a serem apos o termino do update.

@author Thiago Henrique dos Santos
@since 16/01/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Fim()

Return .T.

#INCLUDE "UpdMntCH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA7()
Update para criação do campo TQQ_TANFIL para armazenamento da filial
em que o tanque foi preechido.

@author Pedro Henrique Soares de Souza
@since 27/02/2015

@return Nil Nulo
/*/
//---------------------------------------------------------------------
User Function UPDMNTA7()
	
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTA7IN()}
	Local nVersao := UPDVERSAO
	Local bFinish
	Local bVerEmp

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish, bVerEmp )
	
Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA7IN()
Realiza a criação e ajustes de itens de dicionário.

@author Pedro Henrique Soares de Souza
@since	27/02/2015

@return Nil Nulo
/*/
//---------------------------------------------------------------------
Static Function UPDMNTA7IN()

	Local nTamFil := IIf( FindFunction('FWSizeFilial'), FWSizeFilial(), TAMSX3('B1_FILIAL')[1])
		
	aSX2		:= {}
	aSX3		:= {}
	aSX3Alter	:= {}
	aSX7		:= {}
	aSX9		:= {}
	aSIX		:= {}
	aSXB		:= {}
	aHelp		:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX2 
	---------------------------------------------------------------------*/ 
	aAdd(aSX2, {"TQQ"})
	
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/     
	aAdd( aSX3, { "TQQ", Nil, "TQQ_TANFIL", "C", nTamFil, 0,;	//Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0593, STR0593, STR0593,;					//Tit. Port., Tit.Esp., Tit.Ing.       | ## "Fil. Tanque"
						STR0594, STR0594, STR0594,;					//Desc. Port., Desc.Esp., Desc.Ing.    | ## "Filial do Tanque"
						"@!",;											//Picture
						"",;											//Valid
						X3_NAOUSADO_USADO,;							//Usado
						"",;											//Relacao
						"", 1, X3_NAOALTERA_USADO, "", "",;		//F3, Nivel, Reserv, Check, Trigger
						"S", "N", "V", "R", "",;						//Propri, Browse, Visual, Context, Obrigat
						"",;											//VldUser
						"", "", "",;									//Box Port., Box Esp., Box Ing.
						"", "", "", "033", "",;						//PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					//Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
						
	/*---------------------------------------------------------------------
	PREPARANDO HELP's
	---------------------------------------------------------------------*/
	aAdd( aHelp, { "TQQ_TANFIL", STR0595 } ) //"Indica a filial em que o tanque foi preenchido."
	
Return Nil
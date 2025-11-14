#Include "Protheus.ch"
#define UPDVERSAO 1



//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT89
Criacao do campo A1_TUNICRI.		 

@author Guilherme Freudenburg
@since 25/09/2013
@return .T.
/*/
//---------------------------------------------------------------------
User Function UPDMDT89()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni() }
	Local nVersao := UPDVERSAO

	NGCriaUpd(cModulo,bPrepar,nVersao)

Return 


//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.

@author Guilherme Freudenburg
@since 25/09/2013
@return .T.
/*/
//---------------------------------------------------------------------

Static Function fUpdIni()

	aSX2 := {}
	aSX3 := {}
	aSx3Alter := {}

	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ	
	aAdd(aSX2,{"TM2"})
					
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ 
	//ศอออออออออออออออผ
	
	aAdd(aSX3, {'TM2',nil,'TM2_DOSE','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Dose','Dose','Dose',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Dose do medicamento','Dose do medicamento','Dose do medicamento',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
					
	aAdd(aSX3, {'TM2',nil,'TM2_FORFAR','C',25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Forma','Forma','Forma',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Forma farmac๊utica','Forma farmac๊utica','Forma farmac๊utica',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado 
					'',;//Relacao 
					'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser 
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		 
					'','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra									
    
	//ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ	
	Aadd(aHelp,{"TM2_DOSE","Informe a quantidade da Dose ou a quantidade da Composi็ใo que serแ ministrada ao paciente."})   
	Aadd(aHelp,{"TM2_FORFAR","Informe a Formula Farmac๊utica, que serแ ministrada ao paciente, como : comprimidos,cแpsulas,solu็๕es e etc."})   
	

Return

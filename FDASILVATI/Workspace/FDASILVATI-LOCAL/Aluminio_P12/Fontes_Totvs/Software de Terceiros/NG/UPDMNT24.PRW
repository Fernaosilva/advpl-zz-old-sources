#Include "UPDMNTCH.ch"
#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT24
Update que cria campos de Sulco e altera nomes de campos da tabela de
Calibragem. A tabela será utilizando tanto para calibragem quanto para
medição de sulco.

@author Vitor Emanuel Batista
@since 09/05/2011
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNT24()
	Local cModulo := "MNT" 
	Local bPrepar := {|| UPDMNT24INI() }
	Local nVersao := 2
	Local bFinish := {||}
	Local bVerEmp := {|| NGUPDGFR()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)	
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT24INI
Função que carrega variáveis para alteração do dicionário.

@author Vitor Emanuel Batista
@since 09/05/2011
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNT24INI()

	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp:= {}
	aSx3Alter := {}
	
	#IFDEF SPANISH
		cX3Titulo := "X3_TITSPA"
		cX3Descri := "X3_DESCSPA"
		cX2Nome   := "X2_NOME"
	#ELSE
		#IFDEF ENGLISH
			cX3Titulo := "X3_TITENG"
			cX3Descri := "X3_DESCENG"
			cX2Nome   := "X2_NOME"
		#ELSE
			cX3Titulo := "X3_TITULO"
			cX3Descri := "X3_DESCRIC"
			cX2Nome   := "X2_NOME"
		#ENDIF
	#ENDIF

	//----------------
	// PREPARANDO SX2
	//----------------
	aAdd(aSX2,{'TTO'})
	aAdd(aSX2,{'TTP'})

	NGALTCONTEU("SX2",'TTO',1,cX2Nome,STR0049) //"Calibragem e Medição de Sulco"
	NGALTCONTEU("SX2",'TTP',1,cX2Nome,STR0050) //"Pneus Calibrados e Medidos"
	
	aAdd(aSx3Alter,{'TTP','TTP_NUMCAL',cX3Titulo,STR0051}) //"Número"
	aAdd(aSx3Alter,{'TTP','TTP_NUMCAL',cX3Descri,STR0052}) // "Número Sequencial"
	
	aAdd(aSx3Alter,{'TTO','TTO_NUMCAL',cX3Titulo,STR0051}) //"Número"
	aAdd(aSx3Alter,{'TTO','TTO_NUMCAL',cX3Descri,STR0052}) //"Número Sequencial"
	aAdd(aSx3Alter,{'TTO','TTO_NUMCAL',"X3_TIPO","C"})
		
	aAdd(aSx3Alter,{'TTO','TTO_DTCALI',cX3Titulo,STR0053}) //"Data"
	aAdd(aSx3Alter,{'TTO','TTO_DTCALI',cX3Descri,STR0054}) //"Data calibragem e medição"
	
	aAdd(aSx3Alter,{'TTO','TTO_HRCALI',cX3Titulo,STR0055}) //"Hora"
	aAdd(aSx3Alter,{'TTO','TTO_HRCALI',cX3Descri,STR0056}) //"Hora calibragem e medição"

	//----------------
	// PREPARANDO SX3
	//----------------
	aAdd(aSX3,{	'TTP',Nil,'TTP_SULCO1','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0057,STR0057,STR0057,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Prof. Sulco1"
					STR0058,STR0058,STR0058,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Profundidade do Sulco 1"
					'@E 999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TTP',Nil,'TTP_SULCO2','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0059,STR0059,STR0059,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Prof. Sulco2"
					STR0060,STR0060,STR0060,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Profundidade do Sulco 2"
					'@E 999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TTP',Nil,'TTP_SULCO3','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0061,STR0061,STR0061,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Prof. Sulco3"
					STR0062,STR0062,STR0062,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Profundidade do Sulco 3"
					'@E 999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TTP',Nil,'TTP_PROBLE','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0063,STR0063,STR0063,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Problema"
					STR0064,STR0064,STR0064,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Problema do Pneu"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aHelp,{'TTP_FILIAL',STR0006}) //'Filial do sistema.'
	aAdd(aHelp,{'TTP_NUMCAL',STR0065}) //'Número Sequencial da calibragem e medição de sulco.'
	aAdd(aHelp,{'TTP_PNEU  ',STR0066}) //'Pneu em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTP_DESPN ',STR0067}) //'Descrição do pneu em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTP_CODLOC',STR0068}) //'Localização do pneu em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTP_DESLOC',STR0069}) //'Descrição da localização do pneu em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTP_SULCO1',STR0070}) //'Valor do primeiro sulco.'
	aAdd(aHelp,{'TTP_SULCO2',STR0071}) //'Valor do segundo sulco.'
	aAdd(aHelp,{'TTP_SULCO3',STR0072}) //'Valor do terceiro sulco.'
	aAdd(aHelp,{'TTP_PROBLE',STR0073}) //'Problema encontrado na Calibragem e Medição do Pneu.'
	aAdd(aHelp,{'TTO_FILIAL',STR0006}) //'Filial do sistema'
	aAdd(aHelp,{'TTO_NUMCAL',STR0065}) //'Número Sequencial da calibragem e medição de sulco.'
	aAdd(aHelp,{'TTO_DTCALI',STR0074}) //'Data em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTO_HRCALI',STR0075}) //'Hora em que foi efetuada a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTO_EXECUT',STR0076}) //'Funcionário que efetuou a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTO_NMEXEC',STR0077}) //'Nome do funcionário que efetuou a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTO_BEMPAI',STR0078}) //'Código do Veículo (Pai da Estrutura) em que se efetuou a calibragem e medicação de sulco.'
	aAdd(aHelp,{'TTO_NMBEM ',STR0079}) //'Nome do Veículo (Pai da Estrutura) em que se efetuou a calibragem e medicação de sulco.'
	
Return
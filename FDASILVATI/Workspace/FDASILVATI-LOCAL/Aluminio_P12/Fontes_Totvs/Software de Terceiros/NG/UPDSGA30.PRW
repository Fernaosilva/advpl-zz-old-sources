#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA30()
Inclusao da tabela de cadastro Agro-Pesca/Prodlist

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
User Function UPDSGA30()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA30INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }
	
	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA30INI()
Funcao que carrega variaveis para alteracao do dicionario.

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA30INI()
   
	Local nTamLeg := If((TAMSX3("TA0_CODLEG")[1]) < 1,12,(TAMSX3("TA0_CODLEG")[1]))
	
	aSX2  := {}
	aSX3  := {}
	aSX7  := {}
	aSXB  := {}
	aHelp := {}
	
	//------------------
	//ºPREPARANDO SX2 º
	//------------------
	aAdd(aSX2,{'SB1',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'TEJ',Nil,STR0748,STR0748,STR0748,"C","TEJ_FILIAL+TEJ_CODIGO"})//"Cadastro Agropesca/Prodlist"
	aAdd(aSX2,{'TEM',Nil,STR0749,STR0749,STR0749,"C","TEM_FILIAL+TEM_CODIGO+TEM_CODPRO"})//"Produtos Agropesca/Prodlist"
	
	//---------------
	//PREPARANDO SX3
	//---------------
	aSX3Alter := {}
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_TITULO"	, STR0703}) //"Cap Pro/Con"
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_TITSPA"	, STR0703}) //"Cap Pro/Con"
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_TITENG"	, STR0703}) //"Cap Pro/Con"
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_DESCRIC"	, STR0704}) //"Cap. Produzida/Consumida"
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_DESCENG"	, STR0704}) //"Cap. Produzida/Consumida"
	aAdd(aSX3Alter,{"TEJ","TEJ_CAPMAX","X3_DESCSPA"	, STR0704}) //"Cap. Produzida/Consumida"
	
	//------------------
	//ºPREPARANDO SIX º
	//------------------
	aAdd(aSix,{'TEJ','1','TEJ_FILIAL+TEJ_CODIGO',STR0016,STR0016,STR0016,"S","S"})  //'Codigo'
	aAdd(aSix,{'TEJ','2','TEJ_FILIAL+TEJ_TIPCLA+TEJ_CODIGO',STR0750,STR0750,STR0750,"S","S"})  //'Tipo Classe+Codigo'
	aAdd(aSix,{'TEM','1','TEM_FILIAL+TEM_CODIGO+TEM_CODPRO',STR0751,STR0751,STR0751,"S","S"})  //'Codigo+Produto'
	aAdd(aSix,{'TEM','2','TEM_FILIAL+TEM_CODPRO+TEM_CODIGO',STR0752,STR0752,STR0752,"S","S"})  //'Produto+Codigo'
	
	//------------------
	//ºPREPARANDO SX3 º
	//------------------
	Aadd(aSX3, {"SB1",Nil,"B1_FATOR","N",13,5,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				   STR0753,STR0753,STR0753,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	               STR0754,STR0754,STR0754,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	               "@E 9,999,999.99999",;//Picture
	               "Positivo()",;//Valid
	               X3_EMUSO_USADO,;//Usado
	               " " ,;//Relacao
	               " ",0,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	               "U","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	               " ",;//VldUser
	               " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	               " "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder
	
	//--------------------------------
	//º TEJ - Prodlist/Agro-Pesca 
	//--------------------------------
	aAdd(aSX3,{'TEJ','01','TEJ_FILIAL','C',02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					'' ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'' ,;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','02','TEJ_CODIGO','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0755,STR0755,STR0755,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistChav("TEJ",M->TEJ_CODIGO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','03','TEJ_DESCRI','C',255,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0756,STR0756,STR0756,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','04','TEJ_CAPMAX','N',14,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0757,STR0757,STR0757,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0758,STR0758,STR0758,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999,999.99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TEJ','05','TEJ_UNIMED','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0759,STR0759,STR0759,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0760,STR0760,STR0760,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SAH',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'ExistCpo("SAH")',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
	
	aAdd(aSX3, {'TEJ','06','TEJ_DESUNI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0761,STR0761,STR0761,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SAH->(VDISP(TEJ->TEJ_UNIMED,"AH_UMRES"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','07','TEJ_TIPCLA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0762,STR0762,STR0762,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0763,STR0763,STR0763,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0764,STR0764,STR0764,;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','08','TEJ_OBSERV','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0765,STR0765,STR0765,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0765,STR0765,STR0765,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ','09','TEJ_SIGILO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0705,STR0705,STR0705,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0705,STR0705,STR0705,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0679,;//Box Port.
					STR0679,;//Box Esp.
					STR0679,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEJ','10','TEJ_INFSI','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0706,STR0706,STR0706,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0706,STR0706,STR0706,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA740WSIG()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEJ','11','TEJ_TPSIGI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0707,STR0707,STR0707,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0707,STR0707,STR0707,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("1234")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0708,;//Box Port.
					STR0708,;//Box Esp.
					STR0708,;//Box Ing.
					'','SGAA740WSIG()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEJ','12','TEJ_CODLEG','C',nTamLeg,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0550,STR0550,STR0550,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0550,STR0550,STR0550,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					PesqPict("TA0","TA0_CODLEG"),;//Picture
					'ExistCpo("TA0",M->TEJ_CODLEG)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA740WSIG()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEJ','13','TEJ_EMENTA','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					RetTitle("TA0_EMENTA"),RetTitle("TA0_EMENTA"),RetTitle("TA0_EMENTA"),; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					RetTitle("TA0_EMENTA"),RetTitle("TA0_EMENTA"),RetTitle("TA0_EMENTA"),;//Desc. Port.,Desc.Esp.,Desc.Ing.
					PesqPict("TA0","TA0_EMENTA"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TA0->(VDISP(M->TEJ_CODLEG,"TA0_EMENTA"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','TA0->(VDISP(M->TEJ_CODLEG,"TA0_EMENTA"))','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEJ',Nil,'TEJ_RELATO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0766,STR0766,STR0766,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0766,STR0766,STR0766,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("1234")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0767,;//Box Port.
					STR0767,;//Box Esp.
					STR0767,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//--------------------------------
	//º TEM
	//--------------------------------
	aAdd(aSX3,{'TEM','01','TEM_FILIAL','C',02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					'' ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'' ,;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEM','02','TEM_CODIGO','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0755,STR0755,STR0755,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEM','03','TEM_CODPRO','C',TAMSX3("B1_COD")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0768,STR0768,STR0768,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0768,STR0768,STR0768,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("SB1",M->TEM_CODPRO) .AND. SGAA740LI()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SB1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEM','04','TEM_DESPRO','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0769,STR0769,STR0769,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TEM->TEM_CODPRO,"B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//------------------
	//ºPREPARANDO SX7 º
	//------------------
	aAdd(aSx7,{'TEJ_UNIMED','001','SAH->AH_UMRES','TEJ_DESUNI','P','S','SAH',1,'xFilial("TEJ")+M->TEJ_UNIMED','','S'})
	aAdd(aSX7,{'TEJ_CODLEG','001','TA0->TA0_EMENTA','TEJ_EMENTA','P','S','TA0', 1,'xFilial("TA0")+M->TEJ_CODLEG','','S'})
	
	aAdd(aSX7,{'TEM_CODPRO','001','SB1->B1_DESC','TEM_DESPRO','P','S','SB1',1,'xFilial("SB1")+M->TEM_CODPRO','','S'})

	//------------------
	//ºPREPARANDO HELP º
	//------------------
	aAdd(aHelp,{"B1_FATOR",STR0770}) //"Fator de conversão."
	
	aAdd(aHelp,{'TEJ_FILIAL',STR0059})  //"Filial do sistema."
	aAdd(aHelp,{'TEJ_CODIGO',STR0755})  //"Código Agropesca/Prodlist."
	aAdd(aHelp,{'TEJ_DESCRI',STR0756})  //"Descrição Agropesca/Prodlist."
	aAdd(aHelp,{'TEJ_CAPMAX',STR0758})  //"Capacidade máxima."
	aAdd(aHelp,{'TEJ_UNIMED',STR0771})  //"Código da unidade de medida."
	aAdd(aHelp,{'TEJ_DESUNI',STR0772})  //"Descrição da unidade de medida."
	aAdd(aHelp,{'TEJ_TIPCLA',STR0763+CRLF+STR1059+CRLF+STR1060})  //"Tipo da Classe."
	aAdd(aHelp,{'TEJ_OBSERV',STR0765})  //"Observações."
	aAdd(aHelp,{"TEJ_CAPMAX",STR0773})  //"Capacidade Produzida/Consumida."
	aAdd(aHelp,{"TEJ_RELATO",STR0773+CRLF+STR1001+CRLF+STR1002+CRLF+STR1003+CRLF+STR1004})  //""Informe qual o Relatório do Produto. 1=Materia Prima/Insumo;2=Produto/Subproduto;3=Nenhum"
	aAdd(aHelp,{"TEJ_SIGILO",STR1005+CRLF+STR0984+CRLF+STR0985}) 
	aAdd(aHelp,{"TEJ_INFSI" ,STR1006}) 
	aAdd(aHelp,{"TEJ_TPSIGI",STR1007+CRLF+STR1008+CRLF+STR1009+CRLF+STR1010+CRLF+STR1011})
	aAdd(aHelp,{"TEJ_CODLEG",STR1012})
	aAdd(aHelp,{"TEJ_EMENTA",STR1074})
	
	aAdd(aHelp,{'TEM_FILIAL',STR0059})  //"Filial do sistema."
	aAdd(aHelp,{'TEM_CODIGO',STR0755})  //"Código Agropesca/Prodlist."
	aAdd(aHelp,{'TEM_CODPRO',STR1013})  //"Código do Produto."
	aAdd(aHelp,{'TEM_DESPRO',STR0769})  //"Descricao do Produto."

Return
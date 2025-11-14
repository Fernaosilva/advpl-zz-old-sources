#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA23()
Inclusao de campos do relatorio ibama de Emissoes Gasosas 

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
User Function UPDSGA23()
	
	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA23INI() }
	Local nVersao := UPDVERSAO

	NGCriaUpd( cModulo,bPrepar,nVersao )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA23INI()
Funcao que carrega variaveis para alteracao do dicionario.

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA23INI()

	Local nTamCod := If((TAMSX3("A2_COD")[1]) < 1,6,(TAMSX3("A2_COD")[1]))
	Local nTamLoj := If((TAMSX3("A2_LOJA")[1]) < 1,2,(TAMSX3("A2_LOJA")[1]))
	
	//---------------------------
	// PREPARANDO SX2
	//---------------------------
	aSX2 := {}
	aAdd(aSX2,{"TEA",Nil,STR0741,STR0741,STR0741,"C","TEA_FILIAL+TEA_CODCRE"}) //"Corpo Receptor"
	aAdd(aSX2,{"TEB",Nil,STR0653,STR0653,STR0653,"C","TEB_FILIAL+TEB_ANO+TEB_FONTE+TEB_TRATAM"}) //"Monitoram. Efluentes Líquidos"
	aAdd(aSX2,{"TEC",Nil,STR0654,STR0654,STR0654,"C","TEC_FILIAL+TEC_ANO+TEC_FONTE+TEC_TRATAM+TEC_CODPOL+DTOS(TEC_DATA)"}) // "Poluentes Gerados Efluen. Líq."

	//---------------------------
	// PREPARANDO SIX
	//---------------------------
	aSIX := {}
  	aAdd(aSix,{"TEA","1","TEA_FILIAL+TEA_CODCRE",STR0742,STR0742,STR0742,"S","S"}) //"Tipo + Classe"
	
	aAdd(aSix,{"TEB","1","TEB_FILIAL+TEB_ANO+TEB_FONTE+TEB_TRATAM",STR0739,STR0739,STR0739,"S","S"}) //"Ano + Fonte + Tratamento"

	aAdd(aSix,{"TEC","1","TEC_FILIAL+TEC_ANO+TEC_FONTE+TEC_TRATAM+TEC_CODPOL+DTOS(TEC_DATA)",STR0740,STR0740,STR0740,"S","S"}) //"Ano + Fonte + Tratamento + Poluente + Data"
											
	//---------------------------
	// PREPARANDO SX3
	//---------------------------											    
	aSX3 := {}
	//---------------------------
	// TEA - CORPO REC
	//---------------------------
	aAdd(aSX3,{	'TEA',Nil,'TEA_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra     

		aAdd(aSX3,{"TEA",Nil,"TEA_CODCRE","C",06,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0743,STR0743,STR0743,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0741,STR0741,STR0741,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"EXISTCHAV('TEA',M->TEA_CODCRE)" ,;//Valid
					X3_EMUSO_USADO,;	//Usado
					" " ,;	//Relacao
					" ",1,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","€",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "	})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TEA",Nil,"TEA_DESCRE","C",40,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0498,STR0498,STR0498,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
	              STR0498,STR0498,STR0498,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","€",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder              
	
	aAdd(aSX3,{"TEA",Nil,"TEA_BITMAP","C",08,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0071,STR0071,STR0071,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
	              STR0744,STR0744,STR0744,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              " " ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })
					
	aAdd(aSX3,{	'TEA',Nil,'TEA_TIPCOR','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0569,STR0569,STR0569,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0569,STR0569,STR0569,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0570,;//Box Port.
					STR0570,;//Box Esp.
					STR0570,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_CLACOR','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0571,STR0571,STR0571,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0571,STR0571,STR0571,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'SGAA680VLD("TEA_CLACOR")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0572,;//Box Port.
					STR0572,;//Box Esp.
					STR0572,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEA',Nil,'TEA_LATGRA','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0573,STR0573,STR0573,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0573,STR0573,STR0573,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LATMIN','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0574,STR0574,STR0574,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0574,STR0574,STR0574,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LATSEG','N',4,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0575,STR0575,STR0575,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0575,STR0575,STR0575,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99.9',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LATTIP','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0576,STR0576,STR0576,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0576,STR0576,STR0576,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("1234")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0577,STR0577,STR0577,;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LONGRA','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0578,STR0578,STR0578,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0578,STR0578,STR0578,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LONMIN','N',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0579,STR0579,STR0579,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0579,STR0579,STR0579,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEA',Nil,'TEA_LONSEG','N',4,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0580,STR0580,STR0580,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0580,STR0580,STR0580,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99.9',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//---------------------------
	// TEB - EFLUENTE
	//---------------------------
	//
	//FOLDER 1
	//
	aAdd(aSX3,{	'TEB',Nil,'TEB_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//ValidX3_EMUSO_USADO
					X3_NAOALTERA_USADO,;//Usado
					'Str(Year(dDataBase),4)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_FONTE','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0582,STR0582,STR0582,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0582,STR0582,STR0582,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TCB",M->TEB_FONTE)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TCB',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_DESFON','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0583,STR0583,STR0583,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0583,STR0583,STR0583,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK('TCB',M->TEB_FONTE,01,'TCB->TCB_DESCRI')",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','',"NGSEEK('TCB',TEB->TEB_FONTE,01,'TCB->TCB_DESCRI')",'','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_TRATAM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0584,STR0584,STR0584,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0584,STR0584,STR0584,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TB6",M->TEB_TRATAM)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TB6TRA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_DESTRA','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0585,STR0585,STR0585,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0585,STR0585,STR0585,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK('TB6',M->TEB_TRATAM,01,'TB6->TB6_DESCRI')",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','',"NGSEEK('TB6',TEB->TEB_TRATAM,01,'TB6->TB6_DESCRI')",'','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_DESCRI','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_EFICIE','N',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0586,STR0586,STR0586,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0586,STR0586,STR0586,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'999',;//Picture
					'Positivo() .and. M->TEB_EFICIE <= 100',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEB',Nil,'TEB_NIVELT','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0587,STR0587,STR0587,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0587,STR0587,STR0587,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0588,;//Box Port.
					STR0588,;//Box Esp.
					STR0588,;//Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_COMPAR','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0589,STR0589,STR0589,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0589,STR0589,STR0589,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0590,;//Box Port.
					STR0590,;//Box Esp.
					STR0590,;//Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//
	//FOLDER 2
	//						
	aAdd(aSX3,{	'TEB',Nil,'TEB_TIPOEM','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0591,STR0591,STR0591,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0591,STR0591,STR0591,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0592,;//Box Port.
					STR0592,;//Box Esp.
					STR0592,;//Box Ing.
					'','SGAA670WHEN("TEB_TIPOEM")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_CORHID','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0593,STR0593,STR0593,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0594,STR0594,STR0594,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEA",M->TEB_CORHID)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TEA',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA670WHEN("TEB_CORHID")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_DESCRE','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK('TEA',TEB->TEB_CORHID,01,'TEA->TEA_DESCRE')",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','',"NGSEEK('TEA',TEB->TEB_CORHID,01,'TEA->TEA_DESCRE')",'','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_CORPRE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0595,STR0595,STR0595,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0595,STR0595,STR0595,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0596,;//Box Port.
					STR0596,;//Box Esp.
					STR0596,;//Box Ing.
					'','SGAA670WHEN("TEB_CORPRE")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_OUTCOR','C',35,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0597,STR0597,STR0597,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0597,STR0597,STR0597,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA670WHEN("TEB_OUTCOR")','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	aAdd(aSX3,{	'TEB',Nil,'TEB_EMPREC','C',nTamCod,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0598,STR0598,STR0598,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0598,STR0598,STR0598,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("SA2",M->TEB_EMPREC+M->TEB_LOJREC)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'FOR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA670WHEN("TEB_EMPREC")','','001','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3,{	'TEB',Nil,'TEB_LOJREC','C',nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0599,STR0599,STR0599,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0599,STR0599,STR0599,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','002','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3,{	'TEB',Nil,'TEB_DESFOR','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK('SA2',TEB->TEB_EMPREC,01,'SA2->A2_NOME')",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//
	//FOLDER 3
	//
	aAdd(aSX3,{	'TEB',Nil,'TEB_TPSOLO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0600,STR0600,STR0600,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0600,STR0600,STR0600,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0601,;//Box Port.
					STR0601,;//Box Esp.
					STR0601,;//Box Ing.
					'','SGAA670WHEN("TEB_TPSOLO")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEB',Nil,'TEB_OUTSOL','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0597,STR0597,STR0597,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0597,STR0597,STR0597,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGAA670WHEN("TEB_OUTSOL")','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TEB',Nil,'TEB_EMISSA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0775,STR0775,STR0775,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0775,STR0775,STR0775,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0776,;//Box Port.
					STR0776,;//Box Esp.
					STR0776,;//Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra					

	//---------------------------
	//TEC - POLUENTES GERADOS 
	//---------------------------
	aAdd(aSX3,{	'TEC',Nil,'TEC_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_FONTE','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0582,STR0582,STR0582,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0582,STR0582,STR0582,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TCB",M->TEC_FONTE)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TCB',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_TRATAM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0584,STR0584,STR0584,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0584,STR0584,STR0584,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TB6TRA',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEC',Nil,'TEC_CODPOL','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0602,STR0602,STR0602,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0602,STR0602,STR0602,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEG",M->TEC_CODPOL)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TEG',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_DESPOL','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(INCLUI,'',NGSEEK('TEG',TEC->TEC_CODPOL,01,'TEG->TEG_DESCRI'))",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','',"NGSEEK('TEG',TEC->TEC_CODPOL,01,'TEG->TEG_DESCRI')",'','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0074,STR0074,STR0074,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'SGAA670VLD("TEC_DATA")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_QUANTI','N',8,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0603,STR0603,STR0603,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0603,STR0603,STR0603,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 99999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_UNIDAD','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0604,STR0604,STR0604,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0604,STR0604,STR0604,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("SAH",M->TEC_UNIDAD)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SAH',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_METODO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0605,STR0605,STR0605,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0605,STR0605,STR0605,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0606,;//Box Port.
					STR0606,;//Box Esp.
					STR0606,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_IDMETO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0607,STR0607,STR0607,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0607,STR0607,STR0607,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TA0",M->TEC_IDMETO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_CONSIG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0608,STR0608,STR0608,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0608,STR0608,STR0608,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0679,;//Box Port.
					STR0679,;//Box Esp.
					STR0679,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEC',Nil,'TEC_JUSSIG','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0609,STR0609,STR0609,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0609,STR0609,STR0609,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//---------------------------
	//PREPARANDO SX7
	//---------------------------
	aSX7 := {}
	aAdd(aSX7,{ "TEB_TRATAM"	,"001" ,"TB6->TB6_DESCRI" ,"TEB_DESTRA" ,"P" ,"S" ,"TB6" ,1 ,"xFilial('TB6')+M->TEB_TRATAM" ,"" ,"S" })
	aAdd(aSX7,{ "TEB_FONTE"		,"001" ,"TCB->TCB_DESCRI" ,"TEB_DESFON" ,"P" ,"S" ,"TCB" ,1 ,"xFilial('TCB')+M->TEB_FONTE"  ,"" ,"S" })
	aAdd(aSX7,{ "TEB_CORHID"	,"001" ,"TEA->TEA_DESCRE" ,"TEB_DESCRE" ,"P" ,"S" ,"TEA" ,1 ,"xFilial('TEA')+M->TEB_CORHID" ,"" ,"S" })
	aAdd(aSX7,{ "TEB_EMPREC"	,"001" ,"SA2->A2_LOJA"	  ,"TEB_LOJREC" ,"P" ,"S" ,"SA2" ,1 ,"xFilial('SA2')+M->TEB_EMPREC" ,"" ,"S" })
	aAdd(aSX7,{ "TEB_EMPREC"	,"002" ,"SA2->A2_NOME"	  ,"TEB_DESFOR" ,"P" ,"S" ,"SA2" ,1 ,"xFilial('SA2')+M->TEB_EMPREC" ,"" ,"S" })
	aAdd(aSX7,{ "TEC_CODPOL"	,"001" ,"TEG->TEG_DESCRI" ,"TEC_DESPOL" ,"P" ,"S" ,"TEG" ,1 ,"xFilial('TEG')+M->TEC_CODPOL" ,"" ,"S" })

	//---------------------------
	//PREPARANDO SX9
	//---------------------------
	aSX9 := {}
	aADD(aSX9, {"SAH" ,"" ,"TEC" ,"AH_UNIMED" 					 ,"TEC_UNIDAD"					 ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aADD(aSX9, {"TA0" ,"" ,"TEC" ,"TA0_CODLEG"					 ,"TEC_IDMETO"					 ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aADD(aSX9, {"TCB" ,"" ,"TEB" ,"TCB_CODIGO"					 ,"TEB_FONTE"					 ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aADD(aSX9, {"TEA" ,"" ,"TEB" ,"TEA_CODIGO"					 ,"TEB_CORHID"					 ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aADD(aSX9, {"TEG" ,"" ,"TEC" ,"TEG_CODIGO"					 ,"TEC_CODPOL"    				 ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aADD(aSX9, {"TEB" ,"" ,"TEC" ,"TEB_ANO+TEB_FONTE+TEB_TRATAM" ,"TEC_ANO+TEC_FONTE+TEC_TRATAM" ,"U" ,"1" ,"N" ," " ,"S" ,"S" })
	aAdd(aSX9, {"TEA" ,"" ,"TEB" ,"TEA_CODCRE"					 ,"TEB_CORHID"					 ,"S" ,"1" ,"N" ," " ,"S" ,"S" })
				                                                                                           
				
	//---------------------------
	//PREPARANDO SXA
	//---------------------------
	aSXA := {}
	aAdd(aSXA,{"TEB","1",STR0610,STR0610,STR0610,"U"})  //"Dados Gerais"
	aAdd(aSXA,{"TEB","2",STR0611,STR0611,STR0611,"U"})  //"Água"
	aAdd(aSXA,{"TEB","3",STR0612,STR0612,STR0612,"U"})  //"Solo"

	//---------------------------
	//PREPARANDO SXB
	//---------------------------
	aSXB := {}
	aADD(aSXB,{"TEA   ","1","01","DB",STR0743 ,STR0743	,STR0743 ,"TEA"				   			}) //"C. Receptor"
	aADD(aSXB,{"TEA   ","2","01","01",STR0743 ,STR0743	,STR0743 ,"  "				  			}) //"C. Receptor"
	aADD(aSXB,{"TEA   ","3","01","01",STR0614 ,STR0614	,STR0614 ,"01"				  	   		}) //"Cadastra Novo"
	aADD(aSXB,{"TEA   ","4","01","01",STR0743 ,STR0743	,STR0743 ,"TEA_CODCRE"		  			}) //"C. Receptor"
	aADD(aSXB,{"TEA   ","4","01","02",STR0050 ,STR0050	,STR0050 ,"TEA_DESCRE"		 			}) //"Descricao" 
	aADD(aSXB,{"TEA   ","5","01",""  ,""	  ,""		,""		 ,"TEA->TEA_CODCRE"				})
	
	aADD(aSXB,{"TB6TRA","1","01","DB",STR0613 ,STR0613	,STR0613 ,"TB6"		   					})
	aADD(aSXB,{"TB6TRA","2","01","01",STR0016 ,STR0016	,STR0016 ,"   "		  					}) //"Código"
	aADD(aSXB,{"TB6TRA","2","02","02",STR0050 ,STR0050	,STR0050 ,"   "		  					}) //"Descrição"
	aADD(aSXB,{"TB6TRA","3","01","01",STR0614 ,STR0614	,STR0614 ,"01"		   					})
	aADD(aSXB,{"TB6TRA","4","01","01",STR0016 ,STR0016	,STR0016 ,"TB6_CODTIP" 					})
	aADD(aSXB,{"TB6TRA","4","01","02",STR0050 ,STR0050	,STR0050 ,"TB6_DESCRI" 					})
	aADD(aSXB,{"TB6TRA","4","01","03",STR0062 ,STR0062	,STR0062 ,"TB6_TIPO"   					})
	aADD(aSXB,{"TB6TRA","4","02","01",STR0050 ,STR0050	,STR0050 ,"TB6_DESCRI" 					})
	aADD(aSXB,{"TB6TRA","4","02","02",STR0016 ,STR0016  ,STR0016 ,"TB6_CODTIP"					})
	aADD(aSXB,{"TB6TRA","4","02","03",STR0062 ,STR0062	,STR0062 ,"TB6_TIPO"   					})  //"Tipo"
	aADD(aSXB,{"TB6TRA","5","01","  "," "	  ," "		," "	 ,"TB6->TB6_CODTIP"				})
	aADD(aSXB,{"TB6TRA","6","01","  "," "	  ," "		," "	 ,"TB6->TB6_TIPO $ '1/2/4/5'"	})

	//---------------------------
	//PREPARANDO HELP
	//---------------------------
	aHelp := {}
	aAdd(aHelp,{'TEA_FILIAL',STR0747})	//'Filial de cadastro.'
	aAdd(aHelp,{"TEA_TIPCOR",STR0615})  //"Tipo do Corpo Receptor. 1=Água Doce;2=Água Salina;3=Água Salobra"
	aAdd(aHelp,{"TEA_CLACOR",STR0979+CRLF+STR0980+CRLF+STR0981+CRLF+STR0982+CRLF+STR0983})  //"Classe do Corpo Receptor. 1=Classe 1;2=Classe 2;3=Classe 3;4=Classe 4;5=Classe Especial"
	aAdd(aHelp,{"TEA_LATGRA",STR0617})  //"Graus da Latitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LATMIN",STR0618})  //"Minutos da Latitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LATSEG",STR0619})  //"Segundos da Latitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LATTIP",STR0620+CRLF+STR0992+CRLF+STR0993+CRLF+STR0999+CRLF+STR1000})  //"Tipo da Latitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LONGRA",STR0621})  //"Graus da Longitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LONMIN",STR0622})  //"Minutos da Longitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_LONSEG",STR0623})  //"Segundos da Longitude do Corpo Receptor."
	aAdd(aHelp,{"TEA_CODCRE",STR0745})  //'Código do corpo receptor.'
	aAdd(aHelp,{"TEA_DESCRE",STR0746})	//'Descrição do corpo receptor.'
	aAdd(aHelp,{"TEA_BITMAP",STR0744})	//'Imagem do corpo receptor.'
		
	aAdd(aHelp,{"TEB_FILIAL",STR0213})  //"Código da Filial do Sistema."
	aAdd(aHelp,{"TEB_ANO"	,STR0624})  //"Ano de monitoramento do Efluente Líquido."
	aAdd(aHelp,{"TEB_FONTE"	,STR0625})  //"Fonte geradora dos poluentes no Efluente."
	aAdd(aHelp,{"TEB_DESFON",STR0626})  //"Desrição da fonte."
	aAdd(aHelp,{"TEB_TRATAM",STR0627})  //"Tratamento realizado no Efluente."
	aAdd(aHelp,{"TEB_DESTRA",STR0628})  //"Descrição do tratamento."
	aAdd(aHelp,{"TEB_DESCRI",STR0629})  //"Descrição do Monitoramento utilizado."
	aAdd(aHelp,{"TEB_EFICIE",STR0630})  //"Eficiência do tratamento utilizado(%)."
	aAdd(aHelp,{"TEB_NIVELT",STR0631})  //"Nível do Tratamento. 1=Primário;2=Secundário;3=Terciário"
	aAdd(aHelp,{"TEB_COMPAR",STR0632})  //"Compartimento da Emissão. 1=Água;2=Solo;3=Ar"
	aAdd(aHelp,{"TEB_TIPOEM",STR0633})  //"Tipo de Emissão. 1=Direta;2=Indireta"
	aAdd(aHelp,{"TEB_CORHID",STR0634})  //"Corpo Hídrico receptor da emissão."
	aAdd(aHelp,{"TEB_DESCRE",STR0635})  //"Descrição do corpo Hídrico."
	aAdd(aHelp,{"TEB_CORPRE",STR0636+CRLF+STR0994+CRLF+STR0995+CRLF+STR0996})  //"Corpo Receptor."
	aAdd(aHelp,{"TEB_OUTCOR",STR0637})  //"Descrição de outro corpo receptor."
	aAdd(aHelp,{"TEB_EMPREC",STR0638})  //"Empresa receptora do efluente."
	aAdd(aHelp,{"TEB_LOJREC",STR0639})  //"Loja receptora do efluente."
	aAdd(aHelp,{"TEB_DESFOR",STR0640})  //"Descrição da empresa."
	aAdd(aHelp,{"TEB_TPSOLO",STR0641+CRLF+STR0997+CRLF+STR0998})  //"Tipo de Emissão para o Solo."
	aAdd(aHelp,{"TEB_OUTSOL",STR0642})  //"Descrição de outro tipo de emissão para o Solo."
	aAdd(aHelp,{"TEB_EMISSA",STR0777})  //"Identificação do Tipo de Emissão do Efluente. 1=Acidental;2=Processo"

	aAdd(aHelp,{"TEC_FILIAL",STR0213})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TEC_ANO"	,STR0643})  //"Ano de geração do poluente."
	aAdd(aHelp,{"TEC_FONTE"	,STR0625})  //"Fonte geradora dos poluentes no Efluente."
	aAdd(aHelp,{"TEC_TRATAM",STR0627})  //"Tratamento realizado no Efluente."
	aAdd(aHelp,{"TEC_CODPOL",STR0644})  //"Código do Poluente."
	aAdd(aHelp,{"TEC_DESPOL",STR0645})  //"Descrição do Poluente."
	aAdd(aHelp,{"TEC_DATA"	,STR0646})  //"Data de geração do Poluente."
	aAdd(aHelp,{"TEC_QUANTI",STR0647})  //"Quantidade de Poluente gerado."
	aAdd(aHelp,{"TEC_UNIDAD",STR0648})  //"Unidade do Poluente gerado."
	aAdd(aHelp,{"TEC_METODO",STR0649+CRLF+STR0989+CRLF+STR0990+CRLF+STR0991})  //"Método de Medição Utilizado."
	aAdd(aHelp,{"TEC_IDMETO",STR0650})  //"Identificação do Método."
	aAdd(aHelp,{"TEC_CONSIG",STR0651})  //"Informação sigilosa? 1=Sim;2=Não"
	aAdd(aHelp,{"TEC_JUSSIG",STR0652})  //"Justificativa do Sigilo."

Return
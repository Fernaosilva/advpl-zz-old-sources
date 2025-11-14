#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDSGA03 ³ Autor ³ Taina A. Cardoso      ³ Data ³30/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de novos campos do GEE - Gases do Efeito Estufa     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGASGA													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDSGA03()

	Local cModulo := "SGA"
	Local bPrepar := {|| fSGA03INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fSGA19INI ³ Autor ³ Taina A. Cardoso      ³ Data ³30/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDSGA03	         										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fSGA03INI()


***************************************************
// -- Alteracao do SX2
***************************************************
aSX2 := {}
aAdd(aSX2,{"TD0",Nil,Nil,Nil,Nil,Nil,Nil})      
aAdd(aSX2,{"TD1",Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{"TD4",Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSx2,{"TD5",Nil,Nil,Nil,Nil,Nil,Nil})

***************************************************
// -- Alteracao do SX3
***************************************************

aSX3Alter := {}

aAdd(aSx3Alter,{"TD1","TD1_ESCOPO","X3_VALID"  ,"Pertence('123X')"})
aAdd(aSx3Alter,{"TD1","TD1_ESCOPO","X3_CBOX"   ,"1=1;2=2;3=3;X=Emissoes Biomassa"})
aAdd(aSx3Alter,{"TD1","TD1_TIPFON","X3_VALID"  ,"Pertence('123456') .And. SG460ESC()"})
aAdd(aSx3Alter,{"TD1","TD1_TIPFON","X3_CBOX"   ,"1=Estacionária;2=Móvel;3=Processo;4=Fugitiva;5=Agrícola;6=Aquisição de energia"})
aAdd(aSx3Alter,{"TD4","TD4_FATOR" ,"X3_DECIMAL",5})  
aAdd(aSx3Alter,{"TD4","TD4_FATOR" ,"X3_PICTURE","99,999.99999"})
aAdd(aSx3Alter,{"TD4","TD4_FATOR" ,"X3_USADO",X3_EMUSO_USADO})
aAdd(aSx3Alter,{"TD4","TD4_FATOR" ,"X3_RESERV",X3_OBRIGAT_RESERV})
aAdd(aSx3Alter,{"TD5","TD5_PORCEN","X3_VALID"  ,"If(M->TD5_PORCEN > 100,.F.,.T.)"})

aSX3 := {}
//-----------------------------------//
//TD0 - GASES DO EFEITO ESTUFA       //
//-----------------------------------//
aAdd(aSX3,{	'TD0',Nil,'TD0_PAG','N',11,5,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"PAG","PAG","PAG",; //Tit. Port.,Tit.Esp.,Tit.Ing.   
				"PAG","PAG","PAG",;//Desc. Port.,Desc.Esp.,Desc.Ing. 
				'@E 99,999.99999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ','S',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
/*aAdd(aSX3,{	'TD2',Nil,'TD2_CONUN','N',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Conver Uni","Conver Uni","Conver Uni",; //Tit. Port.,Tit.Esp.,Tit.Ing.   
				"Conversao Unidade","Conversao Unidade","Conversao Unidade",;//Desc. Port.,Desc.Esp.,Desc.Ing. 
				'99999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

 */
***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TD0_PAG","Valor utilizado no cálculo das emissões equivalentes de CO2"})//"Valor utilizado no cálculo das emissões equivalentes de CO2"
aAdd(aHelp,{"TD1_ESCOPO","Escopo em que a Fonte Emissora de Gases se encontra. 1=1;2=2;3=3;X=Biomassa"})
aAdd(aHelp,{"TD1_TIPFON","Indica o tipo da Fonte Emissora de Gases.1=Estácionário;2=Móvel;3=Processo;4=Fugitiva;5=Agrícola;6=Aquisição de Energia"})                                       
//aAdd(aHelp,{"TD2_CONUN","Indicar o fator de conversão de unidade de medida entre produto x fator."})
aAdd(aHelp,{"TD2_TIPFON","Indica o tipo da Fonte Emissora de Gases. Só se aplica quando o escopo for '1'.1=Estacionaria;2=Movel;3=Proceosso;4=Fugitiva;5=Agricola;6=Aquecisão de Energia"})

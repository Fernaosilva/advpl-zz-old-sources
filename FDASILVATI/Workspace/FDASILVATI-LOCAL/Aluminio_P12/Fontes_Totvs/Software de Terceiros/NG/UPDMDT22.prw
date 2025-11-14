#Include "Protheus.ch"
#include "UPDNGCH.ch"

#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDMDT22  ³ Autor ³ Hugo Rizzo Pereira    ³ Data ³22/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria as tabela relacionada aos                   ³±±
±±³          ³Exames x Aso                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT22()

Local cModulo := "MDT" 
Local bPrepar := {|| fMDT22() }
Local nVersao := UPDVERSAO 
Local bFinish := {|| }
Local bVerEmp := {|| }
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fMDT22   ³Autor ³ Hugo Rizzo Pereira    ³ Data ³22/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT22()

aSX2 		 := {}
aSIX 		 := {}
aSX3 		 := {}
aSx9 		 := {}
aSXB      := {}
aHelp 	 := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{'TKB',Nil,STR0791,STR0791,STR0791,'C','TKB_FILIAL+TKB_NUMASO+TKB_EXAME'})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {'TKB','01','TKB_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0182,STR0182,STR0182,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0143,STR0143,STR0143,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_NAOUSADO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TKB','02','TKB_NUMASO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0787,STR0787,STR0787,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0788,STR0788,STR0788,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_NAOUSADO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra			
			
aAdd(aSX3, {'TKB','03','TKB_EXAME','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0789,STR0789,STR0789,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0790,STR0790,STR0790,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_NAOUSADO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SIX º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

aAdd(aSix,{"TKB","1","TKB_FILIAL+TKB_NUMASO+TKB_EXAME",STR0792,STR0792,STR0792,"S","N"})
aAdd(aSix,{"TKB","2","TKB_FILIAL+TKB_EXAME",STR0790,STR0790,STR0790,"S","N"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX9 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSx9,{"TMY",Nil,"TKB","TMY_NUMASO","TKB_NUMASO","S","1","N"," ","S","S"})
aAdd(aSx9,{"TM4",Nil,"TKB","TM4_EXAME","TKB_EXAME","S","1","N"," ","S","S"})

aAdd(aHelp,{'TKB_FILIAL' ,STR0143,Nil,Nil}) //"Filial do sistema"
aAdd(aHelp,{'TKB_NUMASO' ,STR0788,Nil,Nil}) //"Numero do ASO"
aAdd(aHelp,{'TKB_EXAME'  ,STR0790,Nil,Nil}) //"Codigo do Exame"

Return

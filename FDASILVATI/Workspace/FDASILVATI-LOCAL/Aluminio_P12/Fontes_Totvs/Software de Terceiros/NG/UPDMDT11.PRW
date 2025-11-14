#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT11 ³ Autor ³ Denis Hyroshi de Souza³ Data ³25/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao dos campos                                         ³±±
±±³          ³   TLA_NUMFAB - Número de Fabricação do Extintor            ³±±
±±³          ³   TLA_PESOVZ - Peso do Extintor Vazio                      ³±±
±±³          ³   TLA_PESOCH - Peso do Extintor Cheio                      ³±±
±±³          ³   TLA_PESOUN - Unidade de Medida do Peso do Extintor       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Protheus10³ Update correspondente no Protheus10 - UPDMDT67             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT11()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }

	NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUpdIni   ³Autor ³ Denis Hyroshi de Souza³ Data ³03/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT11                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdIni()

aSX2 := {}
aSIX := {}
aSX3 := {}
aSX6 := {}
aSX7 := {}
aSXB := {}
aSx3Alter := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{"TLA",Nil,Nil,Nil,Nil,Nil,Nil})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3,{	"TLA",Nil,"TLA_NUMFAB","C",15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Num. Fabric.","Num. Fabric.","Num. Fabric.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Numero Fabricacao","Numero Fabricacao","Numero Fabricacao",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TLA",Nil,"TLA_PESOVZ","N",8,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Peso Vazio","Peso Vazio","Peso Vazio",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Peso Vazio","Peso Vazio","Peso Vazio",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"@E 999,999.9",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TLA",Nil,"TLA_PESOCH","N",8,1,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Peso Cheio","Peso Cheio","Peso Cheio",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Peso Cheio","Peso Cheio","Peso Cheio",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"@E 999,999.9",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TLA",Nil,"TLA_PESOUN","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Un.Med. Peso","Un.Med. Peso","Un.Med. Peso",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Un.Med. Peso","Un.Med. Peso","Un.Med. Peso",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"@!",;//Picture
					"EXISTCPO('SX5','62'+M->TLA_PESOUN)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"62",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//Help de campos
aAdd(aHelp,{"TLA_NUMFAB","Número de Fabricação do Extintor.",,," "})
aAdd(aHelp,{"TLA_PESOVZ","Peso do Extintor Vazio.",,," "})
aAdd(aHelp,{"TLA_PESOCH","Peso do Extintor Cheio.",,," "})
aAdd(aHelp,{"TLA_PESOUN","Unidade de Medida do Peso do Extintor.",,," "})

Return

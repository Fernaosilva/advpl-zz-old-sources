#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDMNT29  ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 06/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera o tamanho do campo T9_VALVENA            		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                                                            
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT29()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT29INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT29INI ³Autor ³ Marcos Wagner Junior  ³ Data ³ 06/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT29                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³Jackson Machado					              ³ Data ³ 06/09/11 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT29INI()
Local lFrota	  := If( SuperGetMv("MV_NGMNTFR",.F.,"N") == "S", .t. , .f. )               
aSX2 := {}
aSx3 := {}
aSx3Alter := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX2,{"ST9"})
aAdd(aSX2,{"TS3"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3,{	"ST9",Nil,"T9_VALVENA","N",12,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0989,STR0989,STR0989,; //"Valor Venal" //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Prof. Sulco3"
				STR0990,STR0990,STR0990,;//"Valor Venal do Bem" //Desc. Port.,Desc.Esp.,Desc.Ing. //"Profundidade do Sulco 3"
				"@E 999,999,999.99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TS3_PLACA")
	If !lFrota
		aAdd(aSx3Alter,{"TS3","TS3_PLACA","X3_USADO",X3_NAOUSADO_USADO})
		aAdd(aSx3Alter,{"TS3","TS3_PLACA","X3_BROWSE","N"})
	Else
		aAdd(aSx3Alter,{"TS3","TS3_PLACA","X3_USADO",X3_EMUSO_USADO})
	Endif
Endif
aAdd(aSx3Alter,{"TS3","TS3_PLACA","X3_RESERV",X3_USADO_RESERV})
aAdd(aSx3Alter,{"TS3","TS3_PLACA","X3_OBRIGAT",""})
aAdd(aSx3Alter,{"TS3","TS3_CODBEM","X3_F3","ST9"})

aAdd(aSx3Alter,{"TS3","TS3_STATUS","X3_RELACAO","IF(INCLUI,'1',TS3->TS3_STATUS)"})
aAdd(aSx3Alter,{"TS3","TS3_STATUS","X3_WHEN","!Inclui"})

If !lFrota
	nOrder := NGRETORDEM("TS3","TS3_FILIAL+TS3_PLACA+TS3_CODBEM",.F.)
	dbSelectArea("SIX")
	dbSetOrder(1)
	If dbSeek("TS3"+AllTrim(Str(nOrder)))
		RecLock("SIX",.F.)
		dbDelete()
		MsUnLock("SIX")
	Endif
Endif

aAdd(aHelp,{"T9_VALVENA",STR0991,Nil,Nil}) //"Indica o valor venal do bem."

Return

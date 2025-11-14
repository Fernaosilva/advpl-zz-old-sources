#INCLUDE "FIVEWIN.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
#INCLUDE "KEXA950.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KEXA950  ³ Autor ³ Almeida               ³ Data ³ 01/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa executa uma Mala Direta do Cadastro de Clientes   ³±±
±±³          ³ o filtro ira indicar no campo SA1_MALADIR quais registros  ³±±
±±³          ³ satisfazem a condicao.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ºAlteracao ³ Priscila Prado  - 25/11/04                                 º±±
±±º			 ³ Adaptado para Nicaragua pelo fato de ter que aparecer      º±±
±±º          ³ "persona natural" ao inves de "pessoa fisica".             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA950()    

                     
PRIVATE aRotina  := { { OemToAnsi(STR0055) ,"K950FIL()",0,3}, ;  // "Filtro"
                       { OemToAnsi(STR0056) ,"KEXA952()",0,2}, ;  // "Gerar Etiqueta
                       { OemToAnsi(STR0057) ,"KEXA951()",0,1}}    // "Gera Relatorio"


dbSelectArea("SA1")
//dbSetOrder(8)
DbOrderNickName("KEXSA13")
mBrowse( 6, 1,22,75,"SA1",,,,,,,'INISA1()','FIMSA1()')

Return (.t.)
                                
// Filtro do Mbrowse                 
Function INISA1()
//SA1->(DBSetOrder(8))
DbSelectArea("SA1")
DbOrderNickName("KEXSA13")
Return xFilial("SA1") + 'S' 

Function FIMSA1()
//SA1->(DBSetOrder(8))
DbSelectArea("SA1")
DbOrderNickName("KEXSA13")
Return xFilial("SA1") + 'S' 



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ K950FIL  ³ Autor ³ Almeida               ³ Data ³ 01/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define o nome do filtro que sera utilizado.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function K950FIL()

Local aRegs    := {}
Local cPerg    := "KEX950"
Local cRet     := space(1)
Local cConteudo:= "" 
Local	nPos     := 0
Local nX       := 0
Local aCampos  := {}            
Local cNomeArq := ""
Local cIndex	:= "" 
Local cConF2   := ""
Local lRet     :=.F.
Local cAtivIni := IIf(cPaisLoc == "SAL",STR0059,STR0028)  //"De Cod. Atividade  "                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Local cAtivFim := IIf(cPaisLoc == "SAL",STR0060,STR0029)  //"Ate Cod. Atividade "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta as Perguntas p/ Adicionar X1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		#define STR0001 "Do Produto         "   (01)           (D2)
//		#define STR0002 "Ate Produto        "
AADD(aRegs,{cPerg,"01",STR0001,STR0001,STR0001,"MV_CH1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"02",STR0002,STR0002,STR0002,"MV_CH2","C",15,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
//		#define STR0003 "Do Grupo de Prod.  "   (02)           (D2)
//		#define STR0004 "Ate Grupo de Prod. "
AADD(aRegs,{cPerg,"03",STR0003,STR0003,STR0003,"MV_CH3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"04",STR0004,STR0004,STR0004,"MV_CH4","C",04,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
//		#define STR0005 "Da Data de Compra  "   (03)           (F2)
//		#define STR0006 "Ate Data de Compra "
AADD(aRegs,{cPerg,"05",STR0005,STR0005,STR0005,"MV_CH5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",STR0006,STR0006,STR0006,"MV_CH6","D",08,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0007 "Por Vol.Vendas(Qtd)"   (04)           (D2)
//		#define STR0008 "Ate Vol.Vendas(Qtd)"
AADD(aRegs,{cPerg,"07",STR0007,STR0007,STR0007,"MV_CH7","N",11,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08",STR0008,STR0008,STR0008,"MV_CH8","N",11,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0009 "Por Vol.Vendas(Vlr)"   (05)           (F2)
//		#define STR0010 "Ate Vol.Vendas(Vlr)"
AADD(aRegs,{cPerg,"09",STR0009,STR0009,STR0009,"MV_CH9","N",14,2,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10",STR0010,STR0010,STR0010,"MV_CHA","N",14,2,0,"G","(mv_par10>=mv_par09)","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0011 "Por Cod. do Cliente"   (06)           (A1)
//		#define STR0012 "Ate Cod. do Cliente"
AADD(aRegs,{cPerg,"11",STR0011,STR0011,STR0011,"MV_CHB","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
AADD(aRegs,{cPerg,"12",STR0012,STR0012,STR0012,"MV_CHC","C",06,0,0,"G","(mv_par12>=mv_par11)","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","CLI",""})
//		#define STR0013 "Da  Loja           "   (07)           (A1)
//		#define STR0014 "Ate Loja           " 
AADD(aRegs,{cPerg,"13",STR0013,STR0013,STR0013,"MV_CHD","C",02,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"14",STR0014,STR0014,STR0014,"MV_CHE","C",02,0,0,"G","(mv_par14>=mv_par13)","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0015 "Por Cond. Pgto     "   (08)           (F2)
//		#define STR0016 "Ate Cond. Pgto     "
AADD(aRegs,{cPerg,"15",STR0015,STR0015,STR0015,"MV_CHF","C",03,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","SE4",""})
AADD(aRegs,{cPerg,"16",STR0016,STR0016,STR0016,"MV_CHG","C",03,0,0,"G","(mv_par16>=mv_par15)","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","SE4",""})
//		#define STR0017 "Por Forma de Pgto  "   (09)           (E1)
//		#define STR0018 "Ate Forma de Pgto  "
AADD(aRegs,{cPerg,"17",STR0017,STR0017,STR0017,"MV_CHH","C",03,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","24",""})
AADD(aRegs,{cPerg,"18",STR0018,STR0018,STR0018,"MV_CHI","C",03,0,0,"G","(mv_par18>=mv_par17)","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","24",""})
//		#define STR0019 "Por Vendedor       "   (10)           (F2)
//		#define STR0020 "Ate Vendedor       "
AADD(aRegs,{cPerg,"19",STR0019,STR0019,STR0019,"MV_CHJ","C",06,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"20",STR0020,STR0020,STR0020,"MV_CHL","C",06,0,0,"G","(mv_par20>=mv_par19)","mv_par20","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
//		#define STR0021 "Por Rota           "   (11)           (A1)
//		#define STR0022 "Ate Rota           "
AADD(aRegs,{cPerg,"21",STR0021,STR0021,STR0021,"MV_CHM","C",03,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","PD2",""})
AADD(aRegs,{cPerg,"22",STR0022,STR0022,STR0022,"MV_CHN","C",03,0,0,"G","(mv_par22>=mv_par21)","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","PD2",""})
//    #define STR0023 "Titulos em Aberto  "    // sim , nao , ambos
//		#define STR0050 "SIM"                    (12)          (E1)
//		#define STR0051 "NAO"
//		#define STR0052 "AMBOS"
AADD(aRegs,{cPerg,"23",STR0023,STR0023,STR0023,"MV_CHO","N",01,0,0,"C","","mv_par23",STR0052,STR0052,STR0052,"","",STR0050,STR0050,STR0050,"","",STR0051,STR0051,STR0051,"","","","","","","","","","","","",""})
//		#define STR0024 "Clientes em Atraso "    // sim ou nao ou ambos
//		#define STR0050 "SIM"                    (13)          (E1)
//		#define STR0051 "NAO"
//		#define STR0052 "AMBOS"
AADD(aRegs,{cPerg,"24",STR0024,STR0024,STR0024,"MV_CHP","N",01,0,0,"C","","mv_par24",STR0052,STR0052,STR0052,"","",STR0050,STR0050,STR0050,"","",STR0051,STR0051,STR0051,"","","","","","","","","","","","",""})
//		#define STR0025 "De data Anivers.   "    (14)          (A1)
//		#define STR0026 "Ate data Anivers.  "
AADD(aRegs,{cPerg,"25",STR0025,STR0025,STR0025,"MV_CHQ","D",08,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"26",STR0026,STR0026,STR0026,"MV_CHR","D",08,0,0,"G","(mv_par26>=mv_par25)","mv_par26","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0027 "Tipo de Pessoa     "    (15)          (A1)
//		#define STR0053 "FISICA"
//		#define STR0054 "JURIDICA"
//		#define STR0052 "AMBOS"
If cPaisLoc == "NIC" // Nicaragua
	AADD(aRegs,{cPerg,"27",STR0027,STR0027,STR0027,"MV_CHS","N",01,0,0,"C","","mv_par27",STR0052,STR0052,STR0052,"","","Persona Natural","Persona Natural","Persona Natural","","",STR0054,STR0054,STR0054,"","","","","","","","","","","","",""})
Else
	AADD(aRegs,{cPerg,"27",STR0027,STR0027,STR0027,"MV_CHS","N",01,0,0,"C","","mv_par27",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","",STR0054,STR0054,STR0054,"","","","","","","","","","","","",""})
Endif
//		#define STR0028 "De Cod. Atividade  "    (16)          (A1)
//		#define STR0029 "Ate Cod. Atividade "
AADD(aRegs,{cPerg,"28",cAtivIni,cAtivIni,cAtivIni,"MV_CHT","C",05,0,0,"G","","mv_par28","","","","","","","","","","","","","","","","","","","","","","","","","PD3",""})
AADD(aRegs,{cPerg,"29",cAtivFim,cAtivFim,cAtivFim,"MV_CHU","C",05,0,0,"G","(mv_par29>=mv_par28)","mv_par29","","","","","","","","","","","","","","","","","","","","","","","","","PD3",""})
//		#define STR0030 "De Estado          "    (17)          (A1)
//		#define STR0031 "Ate Estado         "
AADD(aRegs,{cPerg,"30",STR0030,STR0030,STR0030,"MV_CHA","C",02,0,0,"G","","mv_par30","","","","","","","","","","","","","","","","","","","","","","","","","12",""})
AADD(aRegs,{cPerg,"31",STR0031,STR0031,STR0031,"MV_CHB","C",02,0,0,"G","(mv_par31>=mv_par30)","mv_par31","","","","","","","","","","","","","","","","","","","","","","","","","12",""})
//		#define STR0032 "Do  CEP            "    (18)          (A1)
//		#define STR0033 "Ate CEP            "
AADD(aRegs,{cPerg,"32",STR0032,STR0032,STR0032,"MV_CHC","C",08,0,0,"G","","mv_par32","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"33",STR0033,STR0033,STR0033,"MV_CHD","C",08,0,0,"G","(mv_par33>=mv_par32)","mv_par33","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0034 "De Pontos Milhagem "    (19)          (A1)
//		#define STR0035 "Ate Pontos Milhagem"
AADD(aRegs,{cPerg,"34",STR0034,STR0034,STR0034,"MV_CHE","N",12,0,0,"G","","mv_par34","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"35",STR0035,STR0035,STR0035,"MV_CHF","N",12,0,0,"G","(mv_par35>=mv_par34)","mv_par35","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0036 "De Venc. Milhagem  "    (20)          (A1)
//		#define STR0037 "Ate Venc. Milhagem "
AADD(aRegs,{cPerg,"36",STR0036,STR0036,STR0036,"MV_CHG","D",08,0,0,"G","","mv_par36","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"37",STR0037,STR0037,STR0037,"MV_CHH","D",08,0,0,"G","(mv_par37>=mv_par36)","mv_par37","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//		#define STR0038 "Fidelidade         "    (21)          (A1)
//		#define STR0050 "SIM"
//		#define STR0051 "NAO"
//		#define STR0052 "AMBOS"
AADD(aRegs,{cPerg,"38",STR0038,STR0038,STR0038,"MV_CHI","N",01,0,0,"C","","mv_par38",STR0052,STR0052,STR0052,"","",STR0050,STR0050,STR0050,"","",STR0051,STR0051,STR0051,"","","","","","","","","","","","",""})
//    #define STR0039 "Mes de Aniversario "     (22)         (A1) 
//    #define STR0040 "Mes de Aniversario "
AADD(aRegs,{cPerg,"39",STR0039,STR0039,STR0039,"MV_CHJ","N",02,0,0,"G","","mv_par39","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"40",STR0040,STR0040,STR0040,"MV_CHL","N",02,0,0,"G","(mv_par40>=mv_par39)","mv_par40","","","","","","","","","","","","","","","","","","","","","","","","","",""})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona perguntas ao SX1          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !Pergunte(cPerg,.T.)
   Return(.T.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gero um arquivo temporario para guardar todo o cadastro                       ³
//³de clintes antes de iniciar o filtro para que se torne mais                   ³
//³rapido o processamento o unico inconveniente e a limitacao                    ³
//³de 4090 registros.                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³      Trb - Arquivo responsavel pelo filtro do Cliente para mala direta       ³
//³      Trb_Cli  -  Filial + Cliente + Loja                                     ³
//³      Trb_SE1  -  Valida SE1                                                  ³
//³      Trb_SF2  -  Valida SF2                                                  ³
//³      Trb_SD2  -  Valida SD2                                                  ³
//³                                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aCampos,{"TRB_CLI" ,"C",08,0})
AADD(aCampos,{"TRB_SE1" ,"L",02,0})
AADD(aCampos,{"TRB_SF2" ,"L",02,0})
AADD(aCampos,{"TRB_SD2" ,"L",02,0})

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 

cIndex	:= CriaTrab(NIL,.F.)
cConF2   := "TRB_CLI"                 
IndRegua("TRB",cIndex,cConF2,,,"Aguarde...Gerando Indices")
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo SA1                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SA1")
DbsetOrder(1)
DbSeek(xFilial("SA1"))
While !SA1->(Eof()) .and. xFilial("SA1") == SA1->A1_FILIAL 


      //		#define STR0011 "Por Cod. do Cliente"
      //		#define STR0012 "Ate Cod. do Cliente"
      If alltrim(MV_PAR11) # ""  .and. alltrim(MV_PAR12) # ""    
    	  	If SA1->A1_COD < MV_PAR11 .or. SA1->A1_COD > MV_PAR12    
         	SA1->(dbskip())
         	Loop
      	Endif   
      Endif

		//		#define STR0013 "Da  Loja           "
		//		#define STR0014 "Ate Loja           " 
      If alltrim(MV_PAR13) # ""  .and. alltrim(MV_PAR14) # ""    
   	   If SA1->A1_LOJA < MV_PAR13 .or. SA1->A1_LOJA > MV_PAR14    
	         SA1->(dbskip())
     		   Loop
     		Endif   
      Endif
      
      
		//		#define STR0021 "Por Rota           "
		//		#define STR0022 "Ate Rota           "
      If alltrim(MV_PAR21) # ""  .and. alltrim(MV_PAR22) # ""    
     		If SA1->A1_ROTA < MV_PAR21 .or. SA1->A1_ROTA > MV_PAR22    
            SA1->(dbskip())
            Loop
         Endif   
      Endif 
      
		//		#define STR0025 "De data Nascimento "
		// 	#define STR0026 "Ate data Nascimento"
      If MV_PAR25 # CTOD("") .and.  MV_PAR25 # CTOD("")
  	      If DTOS(SA1->A1_DTNASC) < DTOS(MV_PAR25) .or. DTOS(SA1->A1_DTNASC) > DTOS(MV_PAR26)    
     	      SA1->(dbskip())
        	   Loop
   		Endif   
     	Endif 
           
      
 		//		#define STR0027 "Tipo de Pessoa     "  
		//		#define STR0053 "FISICA"
		//		#define STR0054 "JURIDICA"
		//		#define STR0052 "AMBOS"
      If MV_PAR27 # 1
         If MV_PAR27 = 2 .and. UPPER(SA1->A1_PESSOA) # "F"
	         SA1->(dbskip())
   	      Loop
         Elseif   MV_PAR27 = 3 .and. UPPER(SA1->A1_PESSOA) # "J"
	         SA1->(dbskip())
   	      Loop
         Endif
      Endif

		//		#define STR0028 "De Cod. Atividade  "
		//		#define STR0029 "Ate Cod. Atividade "
      If alltrim(MV_PAR28) # ""  .and. alltrim(MV_PAR29) # ""    
      	If SA1->A1_ATIVIDA < MV_PAR28 .or. SA1->A1_ATIVIDA > MV_PAR29    
         	SA1->(dbskip())
         	Loop
         Endif   
      Endif
      
		//		#define STR0030 "De Estado          "
		//		#define STR0031 "Ate Estado         "
      If alltrim(MV_PAR30) # ""  .and. alltrim(MV_PAR31) # ""    
    	   If SA1->A1_EST < MV_PAR30 .or. SA1->A1_EST > MV_PAR31    
            SA1->(dbskip())
            Loop
         Endif
      Endif      
      
        
		//		#define STR0032 "Do  CEP            "
		//		#define STR0033 "Ate CEP            "
      If alltrim(MV_PAR32) # ""  .and. alltrim(MV_PAR33) # ""    
	      If SA1->A1_CEP < MV_PAR32 .or. SA1->A1_CEP > MV_PAR33    
   	      SA1->(dbskip())
      	   Loop
     		 Endif
     	Endif	    

		//		#define STR0034 "De Pontos Milhagem "
		//		#define STR0035 "Ate Pontos Milhagem"
      If MV_PAR34 # 0 .and. MV_PAR35 # 0   
	      If SA1->A1_PTATUFI < MV_PAR34 .or. SA1->A1_PTATUFI > MV_PAR35    
   	      SA1->(dbskip())
      	   Loop
      	Endif   
      Endif

      
		//		#define STR0036 "De Venc. Milhagem  "
		//		#define STR0037 "Ate Venc. Milhagem "
      If MV_PAR36 # CTOD("") .and. MV_PAR37 # CTOD("")    
         If DTOS(SA1->A1_DTVALFI) < DTOS(MV_PAR36) .or. DTOS(SA1->A1_DTVALFI) > DTOS(MV_PAR37)    
            SA1->(dbskip())
            Loop
         Endif   
      Endif

		//		#define STR0038 "Fidelidade         "
		//		#define STR0050 "SIM"
		//		#define STR0051 "NAO"
		//		#define STR0052 "AMBOS"
      If MV_PAR38 # 1
         If MV_PAR38 = 2 .and. SA1->A1_PARTIFI # "1" // SIM
	         SA1->(dbskip())
   	      Loop
         Elseif   MV_PAR38 = 3 .and. SA1->A1_PARTIFI # "2"  // NAO
	         SA1->(dbskip())
   	      Loop
         Endif
      Endif

   	//    #define STR0039 "Mes de Aniversario "
   	//    #define STR0040 "Mes de Aniversario "
      If MV_PAR39 # 0 .and.  MV_PAR40 # 0
         If MONTH(SA1->A1_DTNASC) < MV_PAR39 .or. MONTH(SA1->A1_DTNASC) > MV_PAR40    
           SA1->(dbskip())
           Loop
         Endif   
      Endif
      
     
      DbselectArea("TRB")       
		Reclock("TRB",.T.)
		TRB->TRB_CLI := SA1->A1_COD+SA1->A1_LOJA
     	MSUnlock()     
      DbselectArea("SA1")       
  
      SA1->(Dbskip())

Enddo    



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo SE1 - para tanto deve existir um indice                     ³
//³ xFilial("SE1") + SE1->E1_CLIENTE + SE1_LOJA                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TRB->(DBGOTOP())
While !Trb->(eof())
	
	If MV_PAR23 == 1  .and. MV_PAR24 == 1 

   	Reclock("TRB",.F.)
		TRB->TRB_SE1 := .T.
     	MSUnlock()     

	Else
		
      DbselectArea("SE1")          
      DbsetOrder(2)          // xFilial("SE1") + SE1->E1_CLIENTE + SE1_LOJA       
		Dbseek(xFilial("SE1")+TRB->TRB_CLI) 
		While !Eof() .And.;
		   SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA == xFilial("SE1")+TRB->TRB_CLI
			
         //    #define STR0023 "Titulos em Aberto  "    // sim , nao , ambos
			//		#define STR0050 "SIM"
			//		#define STR0051 "NAO"
			//		#define STR0052 "AMBOS"
			If MV_PAR23 # 1
				If MV_PAR23 = 2 .and. SE1->E1_SALDO == 0  // "SIM ou PENDENTES"
					   SE1->(dbskip())
					   Loop           
				Elseif   MV_PAR23 = 3 .and. SE1->E1_SALDO # 0  // "NAO ou LIQUIDADOS"
					   SE1->(dbskip())
					   Loop
				Endif
			Endif
			
			//		#define STR0024 "Clientes em Atraso "    // sim ou nao ou ambos
			//		#define STR0050 "SIM"
			//		#define STR0051 "NAO"
			//		#define STR0052 "AMBOS"        
			
			// OBS. Somente para Clientes com saldo em aberto
			//      mas a pergunta acima pode matar esta
			If MV_PAR24 # 1 .and. SE1->E1_SALDO # 0
				If MV_PAR24 = 2 .and. dtos(SE1->E1_VENCTO) > dtos(dDataBase)         // Em atraso  
					SE1->(dbskip())
					Loop
				Elseif   MV_PAR24 = 3 .and. dtos(SE1->E1_VENCTO) <= dtos(dDataBase)  // Em dia
					SE1->(dbskip())
					Loop
				Endif
			Endif                                          

			                                               
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Indica como cliente valido         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         DbselectArea("TRB")       
			Reclock("TRB",.F.)
			TRB->TRB_SE1 := .T.
     		MSUnlock()     
		
			Exit
		End
	Endif
   
   DbselectArea("TRB")       
   TRB->(DBSKIP())

Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo SF2 - para tanto deve existir um indice                     ³
//³ xFilial("SF2") + SF2->E1_CLIENTE + SF2_LOJA                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbselectArea("TRB")
TRB->(DBGOTOP())
While !Trb->(eof())
	
	If TRB->TRB_SE1             // Filtro A1 e E1 esta filtrando F2
		
		if MV_PAR05 == CTOD("") .and.  MV_PAR06 == CTOD("") .and.;
			MV_PAR09 == 0 .and. MV_PAR10  == 0 .and.;
			alltrim(MV_PAR15) == ""  .and. alltrim(MV_PAR16) == ""  .and.;
			alltrim(MV_PAR19) == ""  .and. alltrim(MV_PAR20) == ""  .and.;
			alltrim(MV_PAR17) == ""  .and. alltrim(MV_PAR18) == ""
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Indica como cliente valido         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("TRB",.F.)
			TRB->TRB_SF2 := .T.
			MSUnlock()
			
		Else


			// Cabecalho da Nota Fiscal
			DbselectArea("SF2")
			DbsetOrder(2)          // xFilial("SF2") + SF2->E1_CLIENTE + SF2_LOJA
			Dbseek(xFilial("SF2")+TRB->TRB_CLI)
			While !Eof() .And.;
				SF2->F2_FILIAL+SF2->F2_CLIENTE+SF2->F2_LOJA == xFilial("SF2")+TRB->TRB_CLI
				
				//		#define STR0005 "Da Data de Compra  "
				//		#define STR0006 "Ate Data de Compra "
				If MV_PAR05 # CTOD("") .and. MV_PAR06 # CTOD("")
					If DTOS(SF2->F2_EMISSAO) < DTOS(MV_PAR05) .or. DTOS(SF2->F2_EMISSAO) > DTOS(MV_PAR06)
						SF2->(dbskip())
						Loop
					Endif
				Endif

				
				//		#define STR0009 "Por Vol.Vendas(Vlr)"
				//		#define STR0010 "Ate Vol.Vendas(Vlr)"
				If MV_PAR09 # 0 .and. MV_PAR09 # 0
					If SF2->F2_VALBRUT < MV_PAR09 .or. SF2->F2_VALBRUT > MV_PAR10
						SF2->(dbskip())
						Loop
					Endif
				Endif
				 
				
				//		#define STR0015 "Por Cond. Pgto     "
				//		#define STR0016 "Ate Cond. Pgto     "
				If alltrim(MV_PAR15) # "" .and. alltrim(MV_PAR16) # ""
					If SF2->F2_COND < MV_PAR15 .or. SF2->F2_COND > MV_PAR16
						SF2->(dbskip())
						Loop
					Endif
				Endif
							 
				            
				//		#define STR0017 "Por Forma de Pgto  "
				//		#define STR0018 "Ate Forma de Pgto  "
				If	alltrim(MV_PAR17) # "" .and. ALLTRIM(MV_PAR18) # ""
					lRet:=.F.
					dbSelectArea("SL4")
					dbSetOrder(1)
					IF dbSeek(xFilial("SL4")+SF2->F2_DUPL)
						WHILE !EOF() .AND. SL4->L4_FILIAL == xFilial("SL4") .AND. SL4->L4_NUM == SF2->F2_DUPL
							//		#define STR0017 "Por Forma de Pgto  "
							//		#define STR0018 "Ate Forma de Pgto  "
							
							If ALLTRIM(SL4->L4_FORMA) >= ALLTRIM(MV_PAR17) .and. ALLTRIM(SL4->L4_FORMA) <= ALLTRIM(MV_PAR18)
								lRet:=.T.
								Exit
							Endif
							
							SL4->(dbSkip())
						END
					ENDIF
					dbSelectArea("SF2")
					if !lRet
						SF2->(dbskip())
						Loop
					Endif
				Endif
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indica como cliente valido         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock("TRB",.F.)
				TRB->TRB_SF2 := .T.
				MSUnlock()
				exit

			Enddo
			
		endif
	endif
	
	DbselectArea("TRB")
	TRB->(DBSKIP())
	
Enddo
      


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo SD2 - para tanto deve existir um indice                     ³
//³ xFilial("SD2") + SD2->E1_CLIENTE + SD2_LOJA                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbselectArea("TRB")       
TRB->(DBGOTOP())
While !Trb->(eof())
	
	 If TRB->TRB_SE1 .and. TRB->TRB_SF2            // Filtro A1 e E1 esta filtrando F2
		
		if alltrim(MV_PAR01) == "" .and. alltrim(MV_PAR02) == ""  .and.;
			alltrim(MV_PAR03) == "" .and. alltrim(MV_PAR04) == ""  .and.;
   		MV_PAR07 == 0  .and. MV_PAR08 == 0
   		   
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Indica como cliente valido         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("TRB",.F.)
			TRB->TRB_SD2 := .T.
			MSUnlock()     
			
		Else
			
			// Cadastro de Itens da Nota Fiscal
			DbselectArea("SD2")          
//			DbsetOrder(14)     // xFilial("SD2") + SD2->D2_CLIENTE + SD2_LOJA       
			DbOrderNickName("KEXSD26")
			Dbseek(xFilial("SD2")+TRB->TRB_CLI)  
			While !Eof() .And.;
				SD2->D2_FILIAL+SD2->D2_CLIENTE+SD2->D2_LOJA == xFilial("SD2")+TRB->TRB_CLI
				
				DBSelectArea("SB1")
				DbSetorder(1)
				Dbseek(xFilial("SB1")+SD2->D2_COD)
				
				DBSelectArea("SB0")
				DbSetorder(1)
				Dbseek(xFilial("SB0")+SD2->D2_COD)
				
				//		#define STR0001 "Do Produto         "
				//		#define STR0002 "Ate Produto        "
				If alltrim(MV_PAR01) # "" .and. alltrim(MV_PAR02) # ""
			   		If SD2->D2_COD < MV_PAR01 .or. SD2->D2_COD > MV_PAR02
				   		SD2->(dbskip())
					   Loop
            		Endif
				Endif
				
				//		#define STR0007 "Por Vol.Vendas(Qtd)"
				//		#define STR0008 "Ate Vol.Vendas(Qtd)"
	
				If MV_PAR07 # 0 .and. MV_PAR08 # 0
					If SD2->D2_QUANT < MV_PAR07 .or. SD2->D2_QUANT > MV_PAR08
						SD2->(dbskip())
						Loop
					Endif
				Endif
				            
				//		#define STR0003 "Do Grupo de Prod.  "
				//		#define STR0004 "Ate Grupo de Prod. "
				If alltrim(MV_PAR03) # "" .and. alltrim(MV_PAR04) # ""
					If SB1->B1_GRUPO < MV_PAR03 .or. SB1->B1_GRUPO > MV_PAR04
						SD2->(dbskip())
						Loop
					Endif
				Endif
								
				//		#define STR0019 "Por Vendedor       "
				//		#define STR0020 "Ate Vendedor       "
				If alltrim(MV_PAR19) # "" .and. alltrim(MV_PAR20) # ""
					If 	(SD2->D2_VEND1 < MV_PAR19 .or. SD2->D2_VEND1 > MV_PAR20) .AND.;
						(SD2->D2_VEND2 < MV_PAR19 .or. SD2->D2_VEND2 > MV_PAR20)
						SD2->(dbskip())
						Loop
					Endif
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indica como cliente valido         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock("TRB",.F.)
				TRB->TRB_SD2 := .T.
				MSUnlock()
						   	
				SD2->(DBSKIP())
				
			End
		endif
	endif    
	
   DbselectArea("TRB")       
   TRB->(DBSKIP())

Enddo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Cadastro de Clientes                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbselectArea("SA1")       
SA1->(DBGOTOP())
While !SA1->(eof()) .and. xFilial("SA1") == SA1->A1_FILIAL 
      
      cRet:=space(1)
                  
      DbSelectArea("TRB")
      Dbsetorder(1)
		If DbSeek(SA1->A1_COD+SA1->A1_LOJA)   // Este Trb somente possui itens desta Filial
 	      If TRB->TRB_SE1 .and. TRB->TRB_SF2 .and. TRB->TRB_SD2
 	   	   cRet := "S" 
     		Endif
      Endif
      
   	DbselectArea("SA1")       
      RECLOCK("SA1",.F.)   
	   SA1->A1_MALADIR := cRet
		MsUnlock()
   	SA1->(DbSkip())

End
   

dbSelectArea("TRB")
dbCloseArea()
Ferase( cNomeArq + ".DBF" )
Ferase( cIndex  + OrdBagExt())

DbSelectArea("SA1")
//DBSetOrder(8)
DbOrderNickName("KEXSA13")
Dbseek(xFilial("SA1") + 'S') 

Return(.t.)



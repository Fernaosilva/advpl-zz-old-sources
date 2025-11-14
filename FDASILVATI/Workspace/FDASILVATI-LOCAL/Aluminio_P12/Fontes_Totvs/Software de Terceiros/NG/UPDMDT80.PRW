#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH.ch"
#DEFINE _nVERSAO 2 //Versao do fonte                         

  
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT80
Update para SS 017828.

@author Thiago Henrique dos Santos
@since 09/07/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

User Function UPDMDT80
Local cModulo := "MDT"
Local bPrepar := {|| FUPDMDT80() }
Local nVersao := _nVERSAO
Local bFinish := {|| fMDT80FIM() }
Local bVerEmp := {|| fMDT80PRE()}
NGCRIAUPD(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return


//---------------------------------------------------------------------
/*/{Protheus.doc} FUPDMDT80
³Funcao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 09/07/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function FUPDMDT80()
Local cModoTN0 	  := "E"
Local cModoUnTN0  := "E"
Local cModoEmpTN0 := "E"
LOCAL nTAMFIL
*
aSIX  := {}
aSX2  := {}
aSX3  := {}
aSX6  := {}
aSX7  := {}
aSX9  := {}
aHELP := {}


// FILIAL PADRAO MDT (NAO USADO)
SX3->(DBSETORDER(2))  
SX3->(DBSEEK("TN0_FILIAL"))
nTAMFIL := SX3->X3_TAMANHO
//PREPARANDO SX2
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("TN0")
   cModoTN0 := SX2->X2_MODO
   If FieldPos('X2_MODOUN') > 0
      cModoUnTN0 := SX2->X2_MODOUN
   Endif
   If FieldPos('X2_MODOEMP') > 0
      cModoEmpTN0 := SX2->X2_MODOEMP
   Endif
EndIf
//PREPARANDO SX2
aAdd(aSX2,{"TJ0",NIL,STR1284,STR1284,STR1284,cModoTN0,"TJ0_FILIAL+TJ0_LAUDO+TJ0_NUMRIS+TJ0_MAT",cModoUnTN0,cModoEmpTN0}) //"Relac. Func. Exposto a Risco"
AADD(ASX2,{"TO0"})
AADD(aSX2,{"TMA"})
AADD(aSX2,{"TN0"})
AADD(aSX2,{"TO1"})
AADD(aSX2,{"TO0"})

AADD(aSX2,{"TMY"})
//PREPARANDO SX3
AADD(aSX3,{"TJ0","01",; // ALIAS, ORDEM
           "TJ0_FILIAL","C",nTAMFIL,0,; // Campo, Tipo, Tamanho, Decimais
           STR0111,STR0111,STR0111,; // Tit. Port.,Tit.Esp.,Tit.Ing. //## "Filial"
           STR0801,STR0801,STR0801,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Filial do sistema"
           "@!",; //Picture
           "",; //Valid
           X3_NAOUSADO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","N"," "," "," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," ","033"," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","02",; // ALIAS, ORDEM
           "TJ0_LAUDO","C",12,0,; // Campo, Tipo, Tamanho, Decimais
           STR0780,STR0780,STR0780,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Laudo"
           STR0781,STR0781,STR0781,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Codigo do Laudo"
           "@!",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","03",; // ALIAS, ORDEM
           "TJ0_NUMRIS","C",9,0,; // Campo, Tipo, Tamanho, Decimais
           STR0851,STR0851,STR0851,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Risco"
           STR0852,STR0852,STR0852,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Numero do Risco"
           "@9",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","04",; // ALIAS, ORDEM
           "TJ0_MAT","C",6,0,; // Campo, Tipo, Tamanho, Decimais
           STR0106,STR0106,STR0106,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Matricula"
           STR0297,STR0297,STR0297,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Matricula do Funcionario"
           "@9",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","05",; // ALIAS, ORDEM
           "TJ0_TIPOAD","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1285,STR1285,STR1285,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Adicional"
           STR1286,STR1286,STR1286,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Tipo de Adicional"
           "@!",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           STR1287,STR1287,STR1287,; //Box Port.,Box Esp.,Box Ing. //"1=Insalubridade;2=Periculosidade"
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","06",; // ALIAS, ORDEM
           "TJ0_PERINT","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1288,STR1288,STR1288,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Perc.SESMT"
           STR1289,STR1289,STR1289,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Percentual pelo SESMT"
           "@!",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           STR1290,STR1290,STR1290,; //Box Port.,Box Esp.,Box Ing. // "1=10%;2=20%;3=30%;4=40%;5=Nao Caracteriza"
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","07",; // ALIAS, ORDEM
           "TJ0_PERFOL","N",5,2,; // Campo, Tipo, Tamanho, Decimais
           STR1291,STR1291,STR1291,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Perc.Folha"
           STR1292,STR1292,STR1292,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Percentual pela Folha"
           "@E 99.99",; //Picture
           "POSITIVO()",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","08",; // ALIAS, ORDEM
           "TJ0_DTINEX","D",8,0,; // Campo, Tipo, Tamanho, Decimais
           STR1293,STR1293,STR1293,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Dt.Ini.Expos"
           STR1294,STR1294,STR1294,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Dt.Inicio da Exposicao"
           "@D",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","09",; // ALIAS, ORDEM
           "TJ0_DTFIEX","D",8,0,; // Campo, Tipo, Tamanho, Decimais
           STR1295,STR1295,STR1295,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Dt.Fim.Expos"
           STR1296,STR1296,STR1296,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Dt.Final da Exposicao"
           "@D",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","V","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","10",; // ALIAS, ORDEM
           "TJ0_CONFEX","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1297,STR1297,STR1297,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Confirmado?"
           STR1298,STR1298,STR1298,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Confirma a Exposicao?"
           "@!",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           STR0203,STR0203,STR0203,; //Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TJ0","11",; // ALIAS, ORDEM
           "TJ0_DTCONF","D",8,0,; // Campo, Tipo, Tamanho, Decimais
           STR1299,STR1299,STR1299,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Dt.Conf.Exp."
           STR1300,STR1300,STR1300,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Data Confir. da Exposicao"
           "@D",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " ","MDTA215ALL('TJ0_DTCONF','GETDB')"," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
             
              
AADD(aSX3,{"TN0",NIL,; // ALIAS, ORDEM
           "TN0_VM_ADI","C",16,0,; // Campo, Tipo, Tamanho, Decimais
           STR1285,STR1285,STR1285,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Adicional"
           STR1301,STR1301,STR1301,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Adicional de Risco"
           " ",; //Picture 
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado
           "MDT180ALL('TN0_VM_ADI','GET')" ,; //Relacao
           " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger  
           "S","S","V","V"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," ","MDT180ALL('TN0_VM_ADI','BRW')"," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TN0",NIL,; // ALIAS, ORDEM
           "TN0_PERINT","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1302,STR1302,STR1302,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Intensidade"
           STR1303,STR1303,STR1303,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Percentual de Intensidade"
           "@!",; //Picture
           "MDT180ALL('TN0_PERINT')",; //Valid    
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao 
           " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           STR1290,STR1290,STR1290,; //Box Port.,Box Esp.,Box Ing. // "1=10%;2=20%;3=30%;4=40%;5=Nao Caracteriza"
           " ","!EMPTY(M->TN0_VM_ADI)"," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
 
AADD(aSX3,{"TN0",NIL,; // ALIAS, ORDEM
           "TN0_ADIFOL","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1306,STR1306,STR1306,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Adic.Folha"
           STR1307,STR1307,STR1307,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Adicional em Folha?"
           " ",; //Picture
           " ",; //Valid
           X3_EMUSO_USADO,; //Usado  
           " " ,; //Relacao
           " ",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","N"," ","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder

AADD(aSX3,{"TO0",NIL,; // ALIAS, ORDEM
           "TO0_FINALI","C",1,0,; // Campo, Tipo, Tamanho, Decimais
           STR1308,STR1308,STR1308,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Finalidade"
           STR1308,STR1308,STR1308,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Finalidade"
           "@!",; //Picture
           "MDT210ALL('TO0_FINALI')",; //Valid  
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           STR1309,STR1309,STR1309,; //Box Port.,Box Esp.,Box Ing. // "1=Insalubridade;2=Periculosidade;3=Outros"
           " ","M->TO0_TIPREL='3'"," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
           
           
AADD(aSX3,{"TMY",NIL,; // ALIAS, ORDEM
           "TMY_NOVCC","C",TAMSX3("RA_CC")[1],0,; // Campo, Tipo, Tamanho, Decimais
           STR1334,STR1334,STR1334,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Novo C.Custo"
           STR1335,STR1335,STR1335,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Novo Centro de Custo"
           "@!",; //Picture
           "MDT200NVF(3)",; //Valid
           X3_EMUSO_USADO,; //Usado
           " " ,; //Relacao
           "CTT",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S"," ","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           "","","",; //Box Port.,Box Esp.,Box Ing. 
           " ","MDT200NVF(4)"," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
           
AADD(aSX3,{"TMY",NIL,; // ALIAS, ORDEM
           "TMY_NOVTAR","C",TAMSX3("TN5_CODTAR")[1],0,; // Campo, Tipo, Tamanho, Decimais
           STR1337,STR1337,STR1337,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ## "Nova Tarefa"
           STR1338,STR1338,STR1338,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Nova Tarefa do Func."
           "@!",; //Picture
           "MDT200NVF(5)",; //Valid
           X3_EMUSO_USADO,; //Usado    
           " " ,; //Relacao
           "TN5",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S"," ","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           "","","",; //Box Port.,Box Esp.,Box Ing. 
           " ","MDT200NVF(6)"," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao de campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSx3Alter := {}
	
aAdd(aSx3Alter,{"TMA","TMA_TIPADI","X3_VALID","MDT182ALL('TMA_TIPADI')"})
aAdd(aSx3Alter,{"TO1","TO1_NUMRIS","X3_VALID","MDT216AGE() .AND. MDTA215ALL('TO1_NUMRIS')"})
aAdd(aSx3Alter,{"TO1","TO1_NUMRIS","X3_F3","TN0_FI"})
aAdd(aSx3Alter,{"TN0","TN0_DTAVAL","X3_VALID","IF (!EMPTY(M->TN0_DTAVAL), VALDATA(M->TN0_DTRECO, M->TN0_DTAVAL, 'DATAINVALI'), .T.)"})
aAdd(aSx3Alter,{"TO0","TO0_LAUDO","X3_VALID","MDT210VL()"})



// SIX |
aAdd(aSIX,{"TJ0","1","TJ0_FILIAL+TJ0_LAUDO+TJ0_NUMRIS+TJ0_MAT",;
           STR1313,; // "Laudo+Risco+Matr.Funcionario"
           STR1313,; //
           STR1313,"S","   "," "}) //      
aAdd(aSIX,{"TJ0","2","TJ0_FILIAL+TJ0_NUMRIS+TJ0_MAT",;
           STR1333,; // "Risco+Matricula"
           STR1333,; //
           STR1333,"S","   "," "}) //      

aAdd(aSIX,{"TJ0","3","TJ0_FILIAL+TJ0_NUMRIS+DTOS(TJ0_DTFIEX)",;
           STR1340,; // "Risco+Data Fim"
           STR1340,; //
           STR1340,"S","   "," "}) //      
           

//Preparando SX6

aAdd(aSX6, {"MV_NG2OPL","C",STR1341,;	// ###"Rotinas após LT Pericial. X seleciona, Y automático."
						 			STR1341,;	// ###"Rotinas após LT Pericial. X seleciona, Y automático."
									STR1341,;	// ###"Rotinas após LT Pericial. X seleciona, Y automático."
						 			STR1342,;	// ###"1=Locais, 2=Riscos, 3=Equip., 4=Controles, 5=Quest.,"
						 			STR1342,;	// ###"1=Locais, 2=Riscos, 3=Equip., 4=Controles, 5=Quest.,"
								 	STR1342,;	// ###"1=Locais, 2=Riscos, 3=Equip., 4=Controles, 5=Quest.,"
								 	STR1343,;	// ###"6=Plano de Ação. Ex.: X,1,2, ou Y,1,5,6"
								 	STR1343,;	// ###6=Plano de Ação. Ex.: X,1,2, ou Y,1,5,6"
								 	STR1343,;	// ###6=Plano de Ação. Ex.: X,1,2, ou Y,1,5,6"
								 	"","","","S"})

                  
//PREPARANDO SX7|
aAdd(aSX7,{"TN0_AGENTE","002","MDT180ALL('TN0_VM_ADI','GET')","TN0_VM_ADI","P","N","",0,""," "                 ,"S"})
aAdd(aSX7,{"TO0_TIPREL","001",""                             ,"TO0_FINALI","P","N","",0,"","M->TO0_TIPREL<>'3'","S"})
                           
//asx9      
aADD(aSX9, {"CTT","   ","TMY","CTT_CUSTO"	,"TMY_NOVCC" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TN5","   ","TMY","TN5_CODTAR","TMY_NOVTAR" ,"S","1","N"," ","S","S"})

    

//PREPARANDO HELP
AADD(aHELP,{"TJ0_FILIAL",STR1316}) // "Filial do sistema"
AADD(aHELP,{"TJ0_LAUDO" ,STR1317}) // "Código do Laudo"
AADD(aHELP,{"TJ0_NUMRIS",STR1318}) //"Código do Risco"
AADD(aHELP,{"TJ0_MAT"   ,STR1319})  // "Matrícula do Funcionário"
AADD(aHELP,{"TJ0_TIPOAD",STR1321})  //"Tipo de Adicional"
AADD(aHELP,{"TJ0_PERINT",STR1322})  //"Percentual pelo SESMT"
AADD(aHELP,{"TJ0_PERFOL",STR1323})  //"Percentual em Folha"
AADD(aHELP,{"TJ0_DTINEX",STR1324})  //"Data do Início da Exposição ao Risco"
AADD(aHELP,{"TJ0_DTFIEX",STR1325})  //"Data Final a Exposição ao Risco"
AADD(aHELP,{"TJ0_CONFEX",STR1326})  //"Informe 1=Sim para confirmar a Exposição ao Risco ou 2=Não para confirmação de Não Exposição ao Risco"
AADD(aHELP,{"TJ0_DTCONF",STR1327})  //"Data da confirmação da exposição ao risco"

AADD(aHELP,{"TN0_VM_ADI",STR1329})  //"Adicional de Risco"
AADD(aHELP,{"TN0_PERINT",STR1330})  //"Percentual de Intensidade "
AADD(aHELP,{"TN0_ADIFOL",STR1331})  // "Se igual a 'S', indica que tem adicional e envia email ao RH. Se igual a 'N', indica que não tem adicional e não envia email ao RH."
AADD(aHELP,{"TO0_FINALI",STR1332})  //"Informe qual a finalidade do laudo (Insalubridade, Periculosidade ou Outros)."

AADD(aHELP,{"TMY_NOVCC",STR1336})  //"Indique o novo centro de custo em que o funcionário será alocado após o ASO."
AADD(aHELP,{"TMY_NOVTAR",STR1339})  //"Indique a nova tarefa que o funcionário executará após o ASO."
Return                                                                       


//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT80PRE
Verifica se update que cira o campo com nova função no ASO foi executado

@author Thiago Henrique dos Santos
@since 09/07/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fMDT80PRE()
	Local lRet := 	NGCADICBASE('TMY_NOVFUN','A','TMY',.F.)
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv(STR1105+" UPDMDT49.",.F.) 
		EndIf
	EndIf
Return lRet


//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT80FIM
Executa acoes no final do update, após a criação dos campos

@author Thiago Henrique dos Santos
@since 09/07/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fMDT80FIM()

Return .T.


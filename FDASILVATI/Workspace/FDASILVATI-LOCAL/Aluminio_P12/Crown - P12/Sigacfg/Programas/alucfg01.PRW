#include "rwmake.ch"
#include "Protheus.ch"
#include "Fivewin.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Alucfg01 บ Autor ณ Marcos Santana     บ Data ณ  07/04/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica acesso dos usuarios para fins de auditoria de     บฑฑ
ฑฑบ          ณ acessos. Tambem permite alterar acessos dos usuarios.      บฑฑ
ฑฑบ          ณ 						                                      บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Atualizacoes sofridas desde a Construcao Inicial.                     บฑฑ
ฑฑฬออออออออออัออออออออัอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Analista ณ Data   ณ Motivo da Alteracao                               บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ MSP      ณ17.10.08ณ Correcao na hora de gravar usuario                บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ MSP      ณ17.10.08ณ Correcao na hora de gravar usuario                บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบKatiaBugovณ   09.08ณ Conversao para Oracle.                            บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบFelipe G. ณ22.08.12ณ MIGRACAO PROTHEUS 11			                  บฑฑ
ฑฑบ          ณ        ณ Ajustes no fonte para funcionar na versao 11. A   บฑฑ
ฑฑบ          ณ        ณ funcao AllGroups no P11 nao retorna mais as infor-บฑฑ
ฑฑบ          ณ        ณ macoes de menu, por isso foi inserida a funcao    บฑฑ
ฑฑบ          ณ        ณ FWGrpMenu. Foi inserida tambem a funcao cGetFile, บฑฑ
ฑฑบ          ณ        ณ para que o usuario selecione onde ira salvar o ar-บฑฑ
ฑฑบ          ณ        ณ quivo excel										  บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlex B.   ณ04/03/15ณ Chamado 316085. Corre็ao do tamanho de campo e    บฑฑ
ฑฑบ          ณ        ณ melhoria na fun็ใo de "Insert Into"               บฑฑ
ฑฑศออออออออออฯออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบGilberto   ณ15/07/15ณ Chamado 324960. deletar tabelas existentes.     บฑฑ
ฑฑบ          ณ        ณ                บฑฑ
ฑฑศออออออออออฯออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

USER FUNCTION Alucfg01()                                         

LOCAL   cTitulo := "Acessos dos usuarios"
PRIVATE xRetorno
PRIVATE oUsrBRW
PRIVATE oDialogoTrm                    
PRIVATE nNivel:=1
PRIVATE aUSR,aGrp,aMod,_aMenuGrp
PRIVATE aFathers := {}                                           
PRIVATE lInverte,cMarca
//PRIVATE oUsrMod
PRIVATE oUsrOcr,oUsrMen
PRIVATE aUsrMod
PRIVATE cUsrUsr,cUsrGrp,cUsrOcr,cUsrMod,cUsrMen
PRIVATE FitUsr:=GetNextAlias(),FitGrp:=GetNextAlias(),FitMnu:=GetNextAlias(),TabUsr:=GetNextAlias(),TabMnu:=GetNextAlias()
Private _nSmenu := 0, FUSR := '', FGRP := '', FMNU := ''

FitUsr:='USR_'+SUBSTR(UPPER(Alltrim(cUserName)),1,3)+"_"+Alltrim(Substr(FitUsr,8,3))
FitGrp:='USR_'+SUBSTR(UPPER(Alltrim(cUserName)),1,3)+"_"+Alltrim(Substr(FitGrp,8,3))
FitMnu:='USR_'+SUBSTR(UPPER(Alltrim(cUserName)),1,3)+"_"+Alltrim(Substr(FitMnu,8,3))
TabUsr:='USR_'+SUBSTR(UPPER(Alltrim(cUserName)),1,3)+"_"+Alltrim(Substr(TabUsr,8,3))
TabMnu:='USR_'+SUBSTR(UPPER(Alltrim(cUserName)),1,3)+"_"+Alltrim(Substr(TabMnu,8,3))
  
 //Gilberto- 20150715 - deletar tabelas que nใo foram apagadas  
ApagaTab(FITUSR)
ApagaTab(FITGRP)
ApagaTab(FITMNU)


MsgRun("Gerando tabelas temporarias...",,{|| GeraTabs()}) // gerando tabelas temporarias
Processa({|| GeraUser()},"Verificando usuแrios...")       // gerando tabela temporaria de usuarios
Processa({|| GeraGrup()},"Verificando grupos..."  )       // gerando tabela temporaria de grupos
Processa({|| GeraMenu()},"Verificando menus..."   )       // gerando tabela temporaria de menus

DEFINE MSDIALOG oDialogoTrm FROM 0,0 TO 600,950 TITLE cTitulo PIXEL
GrpParam := TGROUP():Create(oDialogoTrm)
GrpParam:cName := "GrpParam"
GrpParam:cCaption := " Parametros "
GrpParam:nLeft := 7
GrpParam:nTop := 32
GrpParam:nWidth := 692
GrpParam:nHeight := 45 
GrpParam:lShowHint := .F.
GrpParam:lReadOnly := .T.
GrpParam:Align := 0
GrpParam:lVisibleControl := .T.               

GrpOpcao := TGROUP():Create(oDialogoTrm)
GrpOpcao:cName := "GrpOpcao"
GrpOpcao:cCaption := " Op็๕es "
GrpOpcao:nLeft := 705
GrpOpcao:nTop := 32
GrpOpcao:nWidth := 302
GrpOpcao:nHeight := 45 
GrpOpcao:lShowHint := .F.
GrpOpcao:lReadOnly := .T.
GrpOpcao:Align := 0
GrpOpcao:lVisibleControl := .T.               

@ 024,008 Say "Usuแrio: "     SIZE 055,008 PIXEL OF oDialogoTrm
@ 024,066 Say "Rotina:  "     SIZE 055,008 PIXEL OF oDialogoTrm
@ 024,129 Say "Grupo:   "     SIZE 055,008 PIXEL OF oDialogoTrm
@ 024,185 Say "Ocorr๊ncia: "  SIZE 055,008 PIXEL OF oDialogoTrm
@ 024,250 Say "Menu:    "     SIZE 055,008 PIXEL OF oDialogoTrm
cUsrUsr:=space(06)
cUsrRot:=padr('FITUSR',15) 
cUsrGrp:=space(06)
cUsrOcr:=0
cUsrMod:=0             
cUsrMen:=Space(80)                             
aUsrOcr:={'Todas','Unica'}                                             
aUsrMod:={'Todos'}
For z:=1 to Len(aMod)
	Aadd(aUsrMod,aMod[z,3])
Next z 
         
@ 022,030 MsGet cUsrUsr SIZE 015,009 OF oDialogoTrm Picture "999999" PIXEL F3 "USR"
@ 022,085 MsGet cUsrRot SIZE 042,009 OF oDialogoTrm Picture "@!" PIXEL 
@ 022,147 MsGet cUsrGrp SIZE 015,009 OF oDialogoTrm Picture "@!" PIXEL F3 "GRP"
@ 022,216 COMBOBOX oUsrOcr VAR cUsrOcr ITEMS aUsrOcr SIZE 030, 008 OF oDialogoTrm PIXEL 
//@ 022,270 COMBOBOX oUsrMod VAR cUsrMod ITEMS aUsrMod SIZE 075, 008 OF oDialogoTrm PIXEL 
@ 022,270 Get cUsrMen  SIZE 075,009 Picture "@!" OBJECT oUsrMen 

@ 022,356 Button "Atualizar"  SIZE 046,11 Action {|| MsgRun("Verificando movimentos...",,{|| GeraMovi()}) } Of oDialogoTrm Pixel   
@ 022,405 Button "Excel"      SIZE 046,11 Action {|| MsgRun("Exportando para Excel...",,{|| EstExcel() }) } Of oDialogoTrm Pixel   
@ 022,454 Button "Imprimir "  SIZE 046,11 Action {|| ImpUsuarios() } Of oDialogoTrm Pixel 

MsgRun("Verificando movimentos...",,{|| GeraMovi()})

dbSelectArea(TabUsr)
(TabUsr)->(dbGoTop())

//Alex Borges - 04/03/15 - Chamado 316085
//Altera็ใo do campo USUARIO de 35 para 40
aUsrCampos:={;
             {'ROTINA'     ,'','Rotina'   ,'@S15' },;             
    		 {'DESCRICAO'  ,'','Descricao','@S35' },;                                                    
			 {'ACESSOS'    ,'','Acessos'  ,'@S10' },;                                                    			 
			 {'USUARIO'    ,'','Usuario'  ,'@s40' },;
             {'MENU'       ,'','Menu'     ,'@!S30'},;
             {'ORIGEM'     ,'','Origem'   ,'@!'   },;
             {'GRUPO'      ,'','Grupo'    ,'@!'   },;			 				              
             {'MODULO'     ,'','Modulo'   ,''     }}
oUsrBRW:=MsSelect():New(TABUSR,"",,aUsrCampos,@lInverte,@cMarca,{040, 003, 298, 503},,,oDialogoTrm) 
oUsrBRW:oBrowse:Default()
oUsrBRW:oBrowse:lColDrag:=.T.
oUsrBRW:oBrowse:lHScroll:=.F.
oUsrBRW:oBrowse:blDblClick:={|| cUsrMen:=Padr((TABUSR)->MENU,80),oUsrMen:Refresh(),MsgRun("Verificando movimentos...",,{|| GeraMovi((TABUSR)->MENU)})}
oUsrOcr:nAt:=1        

ACTIVATE MSDIALOG oDialogoTrm ON INIT (MyConBar(oDialogoTrm,{||oDialogoTrm:End()})) 
MsgRun("Apagando tabelas temporarias...",,{|| DelTabs()}) 
Return 

Static Function DelTabs()

// Fechando area temporaria.
(TabUsr)->(dbCloseArea())                               
IF File(curdir()+TabUsr+'.DBF')   // quando nao for mais DBF, trocar aqui
	Ferase(curdir()+TabUsr+'.DBF') // quando nao for mais DBF, trocar aqui
End If                            
	If Select(TABMNU) > 0 
		(TabMnu)->(dbCloseArea())
	End If 
	ApagaTab(FITUSR)
	ApagaTab(FITGRP)
	ApagaTab(FITMNU)  
Return 



Static Function GeraTabs()      

aUsr:=AllUsers (.T.)               
aGrp:=AllGroups(.T.)
aMod:=RetModName()

_aStru1 := {}
_aStru2 := {}
_aStru3 := {}

//Alex Borges - 04/03/15 - Chamado 316085
//Altera็ใo do campo USUARIO de 35 para 40
_aStru1:= { {"CODUSU","C",15,0},;
          {"USUARIO","C",40,0},;
          {"GRUPO","C",6,0},;
          {"PRIORIDADE","C",1,0},;
          {"MENU","C",80,0} }

If ! TCCanOpen(FITUSR)
	DbCreate(FITUSR,_aStru1,"TOPCONN")						 	
	DbUseArea(.T.,"TOPCONN",FITUSR,"FUSR",.T.,.T.)
	DbCreateInd(FITUSR+'1',"PRIORIDADE+MENU+CODUSU+USUARIO+GRUPO",{||PRIORIDADE+MENU+CODUSU+USUARIO+GRUPO},.f.)
	DbCreateInd(FITUSR+'2',"GRUPO+PRIORIDADE+CODUSU+USUARIO+MENU",{||GRUPO+PRIORIDADE+CODUSU+USUARIO+MENU},.f.)
Endif

_aStru2:= {{"GRUPO","C",06,0},;
          {"MENU","C",80,0},;     
          {"DESCRICAO","C",28,0}}          
          
If ! TCCanOpen(FITGRP)
	DbCreate(FITGRP,_aStru2,"TOPCONN")						 	
	DbUseArea(.T.,"TOPCONN",FITGRP,"FGRP",.T.,.T.)
	DbCreateInd(FITGRP+'1',"GRUPO+MENU+DESCRICAO",{||GRUPO+MENU+DESCRICAO},.f.)
	DbCreateInd(FITGRP+'2',"MENU+GRUPO+DESCRICAO",{||MENU+GRUPO+DESCRICAO},.f.)
Endif

_aStru3:= {{"MENU","C",80,0},;
          {"ROTINA","C",40,0},;
          {"DESCRICAO","C",80,0},; 
          {"ACESSOS","C",10,0},;           
          {"MODULO","C",30,0}}

If ! TCCanOpen(FITMNU)
	DbCreate(FITMNU,_aStru3,"TOPCONN")						 	
	DbUseArea(.T.,"TOPCONN",FITMNU,"FMNU",.T.,.T.)
	DbCreateInd(FITMNU+'1',"ROTINA+MENU+DESCRICAO+MODULO",{||ROTINA+MENU+DESCRICAO+MODULO},.f.)
Endif

Return

Static Function GeraUser()           
_nSRec := "000000"
ProcRegua(Len(aUsr))
For x:=1 to Len(aUsr)                  
	If !aUsr[x,01,17] //Se o usuario nao estiver bloqueado.
	   If aUsr[x,02,11] // se for prioridade para grupo
			For x2:=1 to Len(aUsr[x,1,10])		
            _nSRec := SOMA1(_nSRec,6)
            cQry:="INSERT INTO "+FITUSR+" (CODUSU,USUARIO,GRUPO,PRIORIDADE,MENU,R_E_C_N_O_) VALUES ('"+aUsr[x,01,01]+"','"+aUsr[x,01,04]+"','"+Alltrim(aUsr[x,1,10,x2])+"','G',' ',"+_nSrec+")"
            //TcSqlExec(cQry)
            //Alex Borges - 04/03/15 - Chamado 316085 		                           
            If TCSQLExec(cQry) != 0
				Alert("Erro ao atualizar a Tabela "+FITUSR+". '"+TCSQLERROR())
			Else
				TcSqlExec( "COMMIT" )
			EndIf	

			Next x2
		Else	 
			For x2:=1 to Len(aUsr[x,3]) // cada elemento = um menu
        		If Substr(aUsr[x,3,x2],3,1) <> 'X' .And. AT('\\',Alltrim(aUsr[x,03,x2])) = 0  .And. !Empty(Substr(Alltrim(aUsr[x,03,x2]),4,80)) // para nao pegar menus invalidos
                    _nSRec := SOMA1(_nSRec,6)							
  				   cQry:="INSERT INTO "+FITUSR+" (CODUSU,USUARIO,GRUPO,PRIORIDADE,MENU,R_E_C_N_O_) VALUES ('"+aUsr[x,01,01]+"','"+aUsr[x,01,04]+"',' ','U','"+Upper(Substr(Alltrim(aUsr[x,03,x2]),4,80))+"',"+_nSrec+")" 
 				   //TcSqlExec(cQry) 
 				   //Alex Borges - 04/03/15 - Chamado 316085 		                           
		            If TCSQLExec(cQry) != 0
						Alert("Erro ao atualizar a Tabela "+FITUSR+". '"+TCSQLERROR())
					Else
						TcSqlExec( "COMMIT" )
					EndIf	

				End If
			Next x2
		End If 				
	End If
	IncProc()
Next x
Return 

Static Function GeraMenu()                        
cQry:=" SELECT * FROM ( "
cQry+=" SELECT B.MENU FROM "+FITUSR+" A INNER JOIN "+FITGRP+" B ON "
cQry+=" A.GRUPO = B.GRUPO AND A.PRIORIDADE='G' "
cQry+=" UNION ALL "
cQry+=" SELECT MENU FROM "+FITUSR+" WHERE MENU <> '' AND PRIORIDADE = 'U' GROUP BY MENU "
cQry+=" ) TAB "
cQry+=" GROUP BY MENU "      
cQry := ChangeQuery(cQry)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),TABMNU,.F.,.T.)
Count To nTot 
dbGoTop()
ProcRegua(nTot)
Do While !Eof()     
   aXnu:=XNULOAD((TABMNU)->MENU)
  	If !Empty(aXnu)             
  		GravaFun(aXnu)   	
   End If        
	IncProc()
	(TABMNU)->(dbSkip())
End Do
//Endif
Return               


Static Function MyConBar(oObj,bObj,oFlx)
LOCAL oBar, lOk, lVolta, lLoop,oDBG10,oDBG02,oBtOk,oNada,oBtcl,oBtcn
DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP    OF oObj                                                                 
DEFINE BUTTON         RESOURCE "S4WB008N"  OF oBar       ACTION Calculadora()                    TOOLTIP "Calc"
DEFINE BUTTON         RESOURCE "S4WB014A"  OF oBar       ACTION Agenda()                         TOOLTIP "Agenda"
DEFINE BUTTON         RESOURCE "S4WB014B"  OF oBar       ACTION Atualizar()                      TOOLTIP "Reler"
DEFINE BUTTON         RESOURCE "S4WB010N"  OF oBar       ACTION ImpUsuarios()                    TOOLTIP "Imprimir"
//DEFINE BUTTON         RESOURCE "EDITABLE"  OF oBar       ACTION U_Fitx013((TABUSR)->MENU)       TOOLTIP "Menu"
//DEFINE BUTTON         RESOURCE "USER"      OF oBar       ACTION Cfgx021()                        TOOLTIP "Usuแrio"
DEFINE BUTTON         RESOURCE "S4WB016N"  OF oBar       ACTION HelProg()                        TOOLTIP "Ajuda"
DEFINE BUTTON oBtOk   RESOURCE "OK"        OF oBar       ACTION (lLoop:=lVolta,lOk:=Eval(bObj)) TOOLTIP "OK"
DEFINE BUTTON oBtOk   RESOURCE "CANCEL"    OF oBar       ACTION (lLoop:=lVolta,lOk:=Eval(bObj)) TOOLTIP "Sair"
oBar:bRClicked:={||AllwaysTrue()}
RETURN NIL
                                                   
Static Function GravaFun(aXnu)
Private nNext := 0 
i:=1
For nI := 1 To Len( aXnu )
	If ( ValType( aXnu [nI][3] ) == 'A' )		
		cCargo := Padr("@"+StrZero(i,3,0)+StrZero(nI,1)+"0",10)		
		If ( __Language == 'SPANISH' )
			cTitle := aXnu [nI][1][2]
		ElseIf ( __Language == 'ENGLISH' )
			cTitle := aXnu [nI][1][3]
		Else
			cTitle := aXnu [nI][1][1]
		EndIf 				
 		cFather := StrZero(nI,1)+"0"
 		Aadd( aFathers, cFather ) 												 		
		Rotina:=Iif(Valtype(aXnu[ni,3])='C',aXnu[ni,3],'')
		If !Empty(Rotina) .And. aXnu[ni,2] = 'E'  //Se for rotina e estiver habilitada, grava
			GravaOpc(cTitle,Rotina,aXnu[ni,6],aXnu[ni,5]) // MSP 17.04.08 Incluido xxxx
		End If		
		IF aXnu[ni,2] <> 'D' // se o grupo nao estiver desabilitado...
			BuildRecur( aXnu [nI][3], , i, nI )		             			
		End If 
	Else
		cCargo := StrZero(i,1)+"0"+StrZero(nNext,6,0)		
		If ( __Language == 'SPANISH' )
			cTitle := aXnu [nI][1][2]
		ElseIf ( __Language == 'ENGLISH' )
			cTitle := aXnu [nI][1][3]
		Else
			cTitle := aXnu [nI][1][1]  			
		EndIf	  
		Rotina:=Iif(Valtype(aXnu[ni,3])='C',aXnu[ni,3],'')			                      
		If !Empty(Rotina) .And. aXnu[ni,2] = 'E'  //Se for rotina e estiver habilitada, grava
			GravaOpc(cTitle,Rotina,aXnu[ni,6],aXnu[ni,5]) // MSP 17.04.08 Incluido xxxx
		End If
	EndIf		
Next nI
Return 

Static Function BuildRecur( aXnu,nn , i, nTipo, lNoSon, nSkip )
Local nI
Local nX
Local nK
Local cTitle
Local cFolder
Local cTipo
Local aReg
Local cAlias
Local cCargo
Local cFather
Local aMenus	:= {}
Default lNoSon	:= .F.
Default nSkip	:= 0

For nI := 1 To Len( aXnu )
	nNext 	:= nNext + 1
	cTipo	:= StrZero(nTipo,1)+"0"	
	If ( __Language == 'SPANISH' )
		cTitle := aXnu [nI][1][2]
	ElseIf ( __Language == 'ENGLISH' )
		cTitle := aXnu [nI][1][3]
	Else
		cTitle := aXnu [nI][1][1]
	EndIf	
	If ( ValType( aXnu [nI][3] ) == 'A' )
		cFather := aFathers[Len(aFathers)]
		lNoSon	:= Ascan( aXnu[nI][3], {|x| ValType(x[3]) == "A" } ) == 0
		nSkip 	+= 1		
		cCargo  := cTipo+StrZero(nNext,6,0)
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 Space(10),;
				 Space(90),;
				 Space(10),;
				 Space(02),;
				 cCargo,;
				 cFather,;
				 i,;
				 "",;
				 1}
		aReg[10] := StrZero(i,6,0)+aReg[7]		
		Aadd(aMenus,Aclone(aReg))		
		Rotina:=Iif(Valtype(aXnu[ni,3])='C',aXnu[ni,3],'')
		If !Empty(Rotina) .And. aXnu[ni,2] = 'E'  //Se for rotina e estiver habilitada, grava
			GravaOpc(cTitle,Rotina,aXnu[ni,6],aXnu[ni,5]) // MSP 17.04.08 Incluido xxxx
		End If
		cFather := cCargo
		Aadd( aFathers, cFather )		               
		IF aXnu[ni,2] <> 'D'
			BuildRecur( aXnu [nI][3], , i, nTipo, lNoSon, @nSkip )					
		End If 		
		Adel( aFathers, Len(aFathers) )
		ASize( aFathers, Len(aFathers)-1 )	
	Else	
		cFather := aFathers[Len(aFathers)]		
		cAlias := aXnu[nI,2]
		For nX:=1 To Len(aXnu[nI,4])
			cAlias += aXnu[nI,4,nX]
		Next nX		
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 aXnu [nI][3],;
				 cAlias,;
				 aXnu [nI][5],;
				 aXnu [nI][6],;
				 cTipo+StrZero(nNext,6,0),;
				 cFather,;
				 i,;
				 "",;
				 aXnu [nI][7]}
		aReg[10] := StrZero(i,6,0)+aReg[7]
		If !Empty(cFather)
			aReg[8] := cFather
		EndIf
		Aadd(aMenus,Aclone(aReg))		              
		Rotina:=Iif(Valtype(aXnu[ni,3])='C',aXnu[ni,3],'')
		If !Empty(Rotina) .And. aXnu[ni,2] = 'E'  //Se for rotina e estiver habilitada, grava
			GravaOpc(cTitle,Rotina,aXnu[ni,6],aXnu[ni,5]) // MSP 17.04.08 Incluido xxxx
		End If		
	EndIf	
Next
Return

Static Function GravaOpc(cTit,cRot,cMod,cXXX)                                                                                  
cModDesc:=""                                  
nPosMod:=Ascan(aMod,{|b| b[1] = Val(cMod)})  
If nPosMod > 0 
	cModDesc:=aMod[nPosMod,3]
End If 
_nSMenu++
//Alex Borges - 04/03/15 - Chamado 316085 		                           
//TCSqlExec("INSERT INTO "+FITMNU+" (MENU,ROTINA,DESCRICAO,MODULO,ACESSOS,R_E_C_N_O_) VALUES ('"+Upper(Left((TABMNU)->MENU,80))+"','"+Left(cRot,40)+"','"+IIf(Len(Left(cTit,25))>0,Left(cTit,25),'Sem Descricao')+"','"+IIf(len(Left(Alltrim(cModDesc),30))>0,Left(Alltrim(cModDesc),30),'Sem Modulo')+"','"+Left(cXXX,10)+"',"+strzero(_nsMenu,6)+")")
If (TCSQLExec("INSERT INTO "+FITMNU+" (MENU,ROTINA,DESCRICAO,MODULO,ACESSOS,R_E_C_N_O_) VALUES ('"+Upper(Left((TABMNU)->MENU,80))+"','"+Left(cRot,40)+"','"+IIf(Len(Left(cTit,25))>0,Left(cTit,25),'Sem Descricao')+"','"+IIf(len(Left(Alltrim(cModDesc),30))>0,Left(Alltrim(cModDesc),30),'Sem Modulo')+"','"+Left(cXXX,10)+"',"+strzero(_nsMenu,6)+")")) != 0
	Alert("Erro ao atualizar a Tabela "+FITMNU+". '"+TCSQLERROR())
Else
	TcSqlExec( "COMMIT" )
EndIf
//TcSqlExec(cQry) 
//Alex Borges - 04/03/15 - Chamado 316085 		                           
If TCSQLExec(cQry) != 0
	Alert("Erro ao atualizar a Tabela "+FITMNU+". '"+TCSQLERROR())
Else
	TcSqlExec( "COMMIT" )
EndIf	


Return 

Static Function GeraGrup()   
_nSRec := "000000"
ProcRegua(Len(aGrp))
For x:=1 to Len(aGrp)                  
	_aMenuGrp := {}
	_aMenuGrp := FWGrpMenu(aGrp[x,1,1])
	For x2:=1 to Len(_aMenuGrp)
		If Substr(_aMenuGrp[x2],3,1) <> 'X' .And. AT('\\',Alltrim(_aMenuGrp[x2])) = 0 .And. !Empty(Substr(Alltrim(_aMenuGrp[x2]),4,80)) // para nao pegar menus invalidos
			_nSRec := SOMA1(_nSRec,6)							
			cQry:="INSERT INTO "+FITGRP+" (GRUPO,DESCRICAO,MENU,R_E_C_N_O_) VALUES ('"+Alltrim(aGrp[x,1,1])+"','"+Alltrim(aGrp[x,1,2])+"','"+Upper(Substr(Alltrim(_aMenuGrp[x2]),4,80))+"',"+_nSrec+")" // //MSP 17.10.08 - Upper no menu para pegar agrupamento.
			//TcSqlExec(cQry) 
			//Alex Borges - 04/03/15 - Chamado 316085 		                           
			If TCSQLExec(cQry) != 0
				Alert("Erro ao atualizar a Tabela "+FITGRP+". '"+TCSQLERROR())
			Else
				TcSqlExec( "COMMIT" )
			EndIf
		EndIf
	Next x2
	IncProc()
Next x
Return

Static Function GeraMovi(a)   
If Select(TABUSR) > 0 
	(TabUsr)->(dbCloseArea())                               
End If 

If Pcount() = 1 
	cUsrMen:=a
End If 	
cQry:=" SELECT "
If oUsrOcr:nAt = 2 
	cQry+=" ROTINA,MIN(DESCRICAO) AS DESCRICAO,USUARIO AS USUARIO, '                                                                                ' AS MENU,ORIGEM,MIN(GRUPO) AS GRUPO, '                              ' AS MODULO, '          ' AS ACESSOS "
Else
	cQry+=" * "  	
End If 
cQry+=" FROM ( "
If Empty(cUsrGrp)
	cQry+=" SELECT A.ROTINA,A.DESCRICAO,B.USUARIO,B.MENU,'U' AS ORIGEM,'                            ' AS GRUPO,A.MODULO,A.ACESSOS "  
	cQry+=" FROM "+FITMNU+" A  " 
	cQry+=" INNER JOIN "+FITUSR+" B " 
	cQry+=" ON A.MENU = B.MENU AND B.PRIORIDADE='U' " 
	If !Empty(cUsrRot)
		cQry+=" AND A.ROTINA  = '"+cUsrRot+"' " 
	End If
	If !Empty(cUsrMen) 
		cQry+=" AND A.MENU = '"+Upper(cUsrMen)+"'" 
	End IF 

	If !Empty(cUsrUsr)
		cQry+=" AND B.CODUSU = '"+cUsrUsr+"' " 
	End If                        
	cQry+=" "
	cQry+=" UNION ALL " 
	cQry+=" " 
End If
cQry+=" SELECT A.ROTINA,A.DESCRICAO,B.USUARIO,C.MENU,'G' AS ORIGEM,C.DESCRICAO AS GRUPO,A.MODULO,A.ACESSOS " 
cQry+=" FROM "+FITMNU+" A  " 
cQry+=" INNER JOIN "+FITGRP+" C ON " 
cQry+=" A.MENU = C.MENU "
If !Empty(cUsrMen) 
	cQry+=" AND A.MENU = '"+Upper(cUsrMen)+"'" 
End IF 
If !Empty(cUsrRot)
	cQry+=" AND A.ROTINA = '"+cUsrRot+"' " 
End If                                      

cQry+=" INNER JOIN  " 
cQry+=" "+FITUSR+" B ON B.GRUPO = C.GRUPO AND B.PRIORIDADE='G' " 
If !Empty(cUsrUsr)
	cQry+=" AND B.CODUSU = '"+cUsrUsr+"' "  //MSP 17.10.08 - Estava nome do usuario e nao o grupo.
End If           
If !Empty(cUsrGrp)
	cQry+=" AND C.GRUPO = '"+cUsrGrp+"' "
End If
cQry+=" )  TAB " 
If oUsrOcr:nAt = 2 
	cQry+=" GROUP BY USUARIO,ROTINA,ORIGEM " 
End IF                                      
cQry+=" ORDER BY USUARIO,MENU "

cQry := ChangeQuery(cQry)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),TABUSR,.F.,.T.)
COPY TO (TABUSR)
(TabUsr)->(dbCloseArea())
dbUseArea( .T.,, TABUSR, TABUSR,.F.,.F.)                          
If Pcount() = 1
	oUsrBRW:oBrowse:Refresh()
End IF 
Return                                                               

Static Function ApagaTab(cTab)
  
If TCCanOpen(cTab)
	cString := "TRUNCATE TABLE "+cTab
	TCSqlExec(cString)
	cString := "DROP TABLE "+cTab
	TCSqlExec(cString)
EndIf	

Return                                          



Static Function EstExcel()
Local oExcelApp

_aExcel   := {}
_cAcessos := ''

If MsgYesNo("Exporta Apenas Acesso em Empresas/Filiais?")
	Processa({|| Cfg01Exc()},"Exportando dados...")	
	Return
EndIf

DbSelectArea(TABUSR)
(TabUsr)->(dbGoTop())

While ! (TABUSR)->(Eof())            

   _cAcessos := ''

   If UPPER(Substr((TABUSR)->ACESSOS,3,1))='X'
   
      _cAcessos := 'Inclui,'   
      
   Endif   
      
   If UPPER(Substr((TABUSR)->ACESSOS,4,1))='X'
    
      _cAcessos += 'Altera,'
        
   Endif 
   
   If UPPER(Substr((TABUSR)->ACESSOS,5,1))='X'      
   
      _cAcessos += 'Exclui'   
      
   Endif   

    aadd(_aExcel, {(TABUSR)->ROTINA, _cACESSOS, (TABUSR)->DESCRICAO, (TABUSR)->USUARIO, (TABUSR)->MENU, (TABUSR)->ORIGEM, (TABUSR)->GRUPO, (TABUSR)->MODULO})       
		
	(TABUSR)->(DbSkip())

Enddo

If !ApOleClient( 'MsExcel' )
	MsgStop("MsExcel nใo instalado.") //"MsExcel nใo instalado."
	RETURN .F.
Else    
	
	_cArqTxt := cGetFile("" , "Selecione o diret๓rio para salvar o arquivo...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
	_cArqTxt += Criatrab(,.f.) + ".CSV"
	_nHdl	 := FCreate( _cArqTxt )

	If _nHdl > 0
	
		_cLin	:= "Atualizado;" + dtoc(dDatabase) + ";" + time()
		_cLin	+= CHR(13)+CHR(10)
		_cLin	+= CHR(13)+CHR(10)
	    _cLin += "Rotina;Acessos;Descricao;Usuario;Menu;Origem;Grupo;Modulo;"
		_cLin	+= CHR(13)+CHR(10)
		fWrite(_nHdl,_cLin)
		For j := 1 To Len(_aExcel)	
			_cLin  := ""
	        _Nx:=7
	        For i := 1 to _Nx 
	            If ValType(_aExcel[j,i]) = "N"
	               _xLin	:= Replace(AllTrim(str(_aExcel[j,i],17,2)),".",",")
	            Else
	    		   _xLin  := _aExcel[j,i]
	    		Endif   
	    		_cLin	+= iif(i==1,"",";") + _xLin
	    	Next
	        _cLin	+= CHR(13)+CHR(10)
	     	fWrite(_nHdl,_cLin)
	    Next
		
		fClose(_nHdl)
		
		oExcelApp:= MsExcel():New()
		oExcelApp:WorkBooks:Open( _cArqTxt )
		oExcelApp:SetVisible(.T.)
		oExcelApp:Destroy()
    
	Else
		MsgAlert( "Falha na cria็ใo do arquivo excel" )
	EndIf
	
EndIf

Return 

Static Function Atualizar()

DelTabs()

MsgRun("Gerando tabelas temporarias...",,{|| GeraTabs()}) // gerando tabelas temporarias
Processa({|| GeraUser()},"Verificando usuแrios...")       // gerando tabela temporaria de usuarios
Processa({|| GeraGrup()},"Verificando grupos..."  )       // gerando tabela temporaria de grupos
Processa({|| GeraMenu()},"Verificando menus..."   )       // gerando tabela temporaria de menus
MsgRun( "Verificando movimentos...",,{|| GeraMovi()} )
Return 

                         
/* Funcao para imprimir usuarios */
Static Function ImpUsuarios()
LOCAL oDlg := NIL
LOCAL cString	:= "SA1"
PRIVATE titulo 	:= ""
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "TORRE1"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0      
wnrel := FunName()            //Nome Default do relatorio

PRIVATE cTitulo := "Usuarios Crown "
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,20 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Times New Roman" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD

oFont08  := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14  := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16  := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont20N := TFont():New("Arial",20,20,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06  := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)

nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif                       
aPrmUsr:={'','','','',''}
aPrmUsr[1]+="Usuแrio: "+Alltrim(cUsrUsr)
//aPrmUsr[2]+="Grupo: "+Alltrim(cUsrGrp)
aPrmUsr[3]+="Ocorr๊ncia: " +Iif(oUsrOcr:nAt = 2,"ฺnica","Todas")
aPrmUsr[4]+="Rotina.: "+cUsrRot 
//aPrmUsr[5]+="M๓dulo: "+Alltrim(aUsrMod[oUsrMod:nAt])
aPrmUsr[5]+="Menu: "+Alltrim(cUsrMen)



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicio do lay-out / impressao                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetPortrait()     
oPrn:StartPage()
ImpUser(aPrmUsr)
oPrn:EndPage()                
              
oPrn:End()                                                      

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o impresso customizado:"					OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "Usuarios Crown"			OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION (oPrn:Print(),oDlg:End())   	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION (oPrn:Preview(),oDlg:End()) 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()
Return

STATIC FUNCTION ImpUser(aPrmUsr)
Processa({|| GeraUsr(aPrmUsr)},"Gerando relat๓rio")
Ms_Flush()
Return

Static Function GeraUsr(aPrmUsr)
dbSelectArea(TABUSR)    
nAntPos:=(TabUsr)->(RECNO())
Count to nTot 
ProcRegua(nTot)
(TabUsr)->(dbGoTop())
nLin:=0                                                
nPag:=0   
nSomaKG:=0
nSomaCM:=0
Do While !(TabUsr)->(Eof())                                  
  IncProc()                  
  If nLin = 0   
    nPag++
    oPrn:StartPage()
  	 oSend(oPrn, "SayBitmap", 030, 050, "CROWN.BMP" , 400, 280 ) // Logotipo em BMP da empresa
	 oPrn:Say(0040,0950,"Relat๓rio de acessos dos usuแrios",oFont16N)
	 oPrn:Box(0120,0500,0300,2350)
	 oPrn:Say(0140,0520,"Data: "+Dtoc(dDatabase)+' - '+time()   ,oFont11)
	 oPrn:Say(0140,2330,"Pแgina: "+Alltrim(Str(nPag,10)),oFont11,,,,1)
	 oPrn:Say(0190,0520,aPrmUsr[1])
	 oPrn:Say(0190,1250,aPrmUsr[2])
	 oPrn:Say(0190,2330,aPrmUsr[3],oFont11,,,,1)	 	 
	 oPrn:Say(0240,0520,aPrmUsr[4])	                   
	 oPrn:Say(0240,2330,aPrmUsr[5],oFont11,,,,1)	 	 	                 
	 
	 oPrn:Box(0330,0050,0390,2350)      
	 nLin:=340
    oPrn:Say(nLin,0070,'Rotina'   , oFont10N)
    oPrn:Say(nLin,0290,'Descri็ใo', oFont10N)
    oPrn:Say(nLin,0750,'Usuแrio'  , oFont10N)
    oPrn:Say(nLin,0980,'Menu'     , oFont10N)  
    oPrn:Say(nLin,1545,'Ori.'     , oFont10N)    
    oPrn:Say(nLin,1620,'Grupo'    , oFont10N)     
    oPrn:Say(nLin,1940,'M๓dulo'   , oFont10N)     
	 nLin:=430                                                                 
  End If     
  oPrn:Say(nLin,0070,(TabUsr)->ROTINA     , oFont10)
  oPrn:Say(nLin,0290,(TabUsr)->DESCRICAO  , oFont10)  
  oPrn:Say(nLin,0750,(TabUsr)->USUARIO    , oFont10)  
  oPrn:Say(nLin,0980,UPPER((TabUsr)->MENU), oFont10)  
  oPrn:Say(nLin,1555,(TabUsr)->ORIGEM     , oFont10)  
  oPrn:Say(nLin,1620,(TabUsr)->GRUPO      , oFont10)  
  oPrn:Say(nLin,1940,(TabUsr)->MODULO     , oFont10)            

  nLin+=50
  (TabUsr)->(dbSkip())    
  If nLin > 3200
    If !Eof()
      oPrn:Say(nLin,2350,'(continua na pr๓xima pแgina...)',oFont10,,,,1)                  
    End If 
    oPrn:EndPage()
    nLin:=0
  End If 
End Do           
nLin+=50
If !(nLin = 0)
   oPrn:Say(nLin+50,0070,Alltrim(Str(nTot,10))+' itens listados. ',oFont10)                     
   oPrn:EndPage()
End If 
dbGoTo(nAntPos)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ Cfg01Exc ณ Autor ณ Felipe Geraldo        ณ Data ณ 25.10.11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Gera relatorio em Excel  								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function Cfg01Exc()

Local _aCabec := {}
Local _aItens := {}
Local _nPos   := 0
Local _cAux   := ""

If !ApOleClient("MSExcel")
 	MsgAlert("Microsoft Excel nใo instalado!")
	Return Nil
EndIf

ProcRegua(Len(aUsr))	
_aCabec := { "Usuario" , "Empresa/Filial" }
For _ni:=1 To Len(aUsr)
	IncProc("Aguarde... Exportando Dados do Usuแrio: " + Alltrim(aUsr[_ni,1,2]) )
	_cAux := ""
	If !aUsr[_ni,1,17]
		Aadd(_aItens , { Alltrim(aUsr[_ni,1,2]) , "" })
		_nPos := Len(_aItens)
		For _nj:=1 To Len(aUsr[_ni,2,6])
			If Empty(_cAux)
				_cAux := Alltrim(aUsr[_ni,2,6,_nj])
			Else
				_cAux := _cAux + " / " + Alltrim(aUsr[_ni,2,6,_nj])
			EndIf
		Next
		_aItens[_nPos,2] := _cAux
	EndIf
Next	
	
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return nil
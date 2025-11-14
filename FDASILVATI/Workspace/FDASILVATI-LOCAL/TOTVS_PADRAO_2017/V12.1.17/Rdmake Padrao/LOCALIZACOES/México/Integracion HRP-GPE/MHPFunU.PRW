#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#include "Fileio.ch"
#DEFINE newLine Chr(10)+Chr(13)
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCriPer  ³Autor  ³ Concepción Carrillo ³ Data ³ 29-07-08³ ±±
±±³Descri‡…o ³ Extrae el criterio de acumulacion usado                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
User Function MHPCriPer(cAcu1,cAcu2,cAcu3,cAcu4)
Local cRet := ""

	IF !Empty(cAcu1)  
		cRet := "01"
	EndIF          
	
	IF !Empty(cAcu2)  
		cRet += "02"
	EndIF          

	IF !Empty(cAcu3)  
		cRet += "03"
	EndIF          	

	IF !Empty(cAcu4)  
		cRet += "04"
	EndIF          	
Return cRet
                                           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSeqPer  ³Autor  ³ Concepción Carrillo ³ Data ³ 29-07-08³ ±±
±±³Descri‡…o ³ Extrae el mes de acumlación de acuerdo al criterio         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
User Function MHPSeqPer(cAcu1,cAcu2,cAcu3,cAcu4)
Local cRet := ""
             
	IF !Empty(cAcu1)     
		IF cAcu1 == 13
			cAcu1:= 12
		EndIF
		IF cAcu1 == 0
			cAcu1:= 1
		EndIF
		cRet := strZero(cAcu1,2)
	Else
		cRet := "01"
	EndIF          
	
	IF !Empty(cAcu2)  
		IF cAcu2 == 13
			cAcu2:= 12
		EndIF
		IF cAcu2 == 0
			cAcu2:= 1
		EndIF
		cRet += strZero(cAcu2,2)
	EndIF          

	IF !Empty(cAcu3)  
		IF cAcu3 == 13
			cAcu3:= 12
		EndIF
		IF cAcu3 == 0
			cAcu3:= 1
		EndIF
		cRet += strZero(cAcu3,2)
	EndIF          	

	IF !Empty(cAcu4)  
		IF cAcu4 == 13
			cAcu4:= 12
		EndIF
		IF cAcu4 == 0
			cAcu4:= 1
		EndIF
		cRet += strZero(cAcu4,2)
	EndIF          	
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPNome    ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Arma el nombre del empleado                               ³ ±±
±±³Función   ³ MHPNomEmp     ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Extrae el Primer Nombre del empleado                      ³ ±±
±±³Función   ³ MHPSecNomEmp  ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Extrae el Segundo Nombre del empleado                     ³ ±±
±±³Función   ³ MHPApPEmp     ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Extrae el Apellido Paterno del empleado                   ³ ±±
±±³Función   ³ MHPApMEmp     ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Extrae el Apellido Materno del empleado                   ³ ±±
±±³Función   ³ MHPNom        ³Autor  ³ Roman Díaz       ³ Data ³         ³ ±±
±±³Descri‡…o ³ Extrae Primer nombre, segundo nombre y Apellidos          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
User Function MHPNomComp(cNomHRP)
Local cRet:=""
Local cPriNom:=""     
Local cSecNom:=""     
Local cPriApe:=""     
Local cSecApe:=""     
	MHPNom(cNomHRP,@cPriApe,@cSecApe,@cPriNom,@cSecNom)
    cRet := AllTrim(cPriNom) + " " + AllTrim(cSecNom) + " " + AllTrim(cPriApe) + " " + AllTrim(cSecApe)
Return AllTrim(cRet)            
      


// Extrae el primer nombre del empleado
User Function MHPNomEmp(cNomHRP)
Local cRet:=""
	MHPNom(cNomHRP,"","",@cRet,"")
Return AllTrim(cRet)            

//Extrae el segundo nombre del empleado
User Function MHPSecNomEmp(cNomHRP)
Local cRet:=""     
	MHPNom(cNomHRP,"","","",@cRet)
Return AllTrim(cRet)   

//Extrae el apellido paterno
User Function MHPApPEmp(cNomHRP)
Local cRet:=""     
	MHPNom(cNomHRP,@cRet,"","","")
Return cRet

//Extrae el apellido materno
User Function MHPApMEmp(cNomHRP)
Local cRet:=""     
	MHPNom(cNomHRP,"",@cRet,"","")
Return cRet

Static Function MHPNom(cNomHRP,cApP,cApM,cNom,cNom2)
Local aNom := u_MHPSplit(cNomHRP,"/")
Local nPos := 0
	
	cApM := ""
	cApP := ""
	cNom := ""            
	cNom2:= ""
	
	IF Len(aNom)<=0
		Return .F.
	EndIF   
	   
	cApP := aNom[1]  
	
	IF Len(aNom)>1
		cApM := aNom[2]  
	EndIF
	IF Len(aNom)>2
		cNom := aNom[3]  
	EndIF         
	IF Len(aNom)<=1
		cApP := ""       
		cNom := aNom[1]
	ElseIF Len(aNom)<=2
		cApM := ""       
		cNom := aNom[2]
	EndIF              
	cApM := AllTrim(cApM)
	cApP := AllTrim(cApP)
	cNom := AllTrim(cNom) 
	
	IF !Empty(cNom)
		
        nPos := At(" ",cNom)
        
        IF (nPos>0 )
	        cNom2:= AllTrim(SubStr(cNom,nPos+1,Len(cNom)))
	        cNom := AllTrim(SubStr(cNom,1, nPos))
	        
        EndIF
	EndIF
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPBajaIMSS ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la CveBaj IMSS,si no trae esta en baja pone 6(otros)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHPBajaIMSS(cCveBaj,cStatus)
Local cRet := cCveBaj

    IF valType(cStatus)=="N"
		cStatus:=cValToChar(cStatus)
	EndIF
	cStatus:=allTrim(cStatus)
	IF !(cStatus=="2" .Or. cStatus=="4" )
		Return ""
	EndIF
	//Estatus 2 baja en maestro de empleado
	//TipoMov 2 y 4 para baja en trayectoria
	IF (cStatus=="2" .Or. cStatus=="4" ) .And. Empty(cCveBaj)
		cRet:="6"
	EndIF


Return cRet


//Función......: MHPTipIMSS 
//Autor  ......: Román Díaz     
//Descripcion..: Función que extrae el tipo IMSS dependiendo de la tabla alfanumerica par101
//Se usa en ...: Tipos de ausencia RCM 
User Function MHPTipIMSS(cKeyCon)
Local cTabIE  := u_MHPVPar("PAR101")
Local cCveMap := ""                               
            
	cCveMap :=AllTrim(u_MHCveMape(cTabIE,cKeyCon)) //Tipos de ausentismo
	IF cCveMap=="F"
		Return "1"
	ElseIF cCveMap=="IM" .OR. cCveMap=="IA" .OR. cCveMap=="IG"
		Return "2"
	EndIF


Return "3"

//Función......: MHPSuperPos 
//Autor  ......: Román Díaz     
//Descripcion..: Función que extrae la superposición para el campo RCM_SOBREP de tipos de ausencias
//Se usa en ...: Tipos de ausencia RCM 
User Function MHPSuperPos(cKeyCon)
Local cTabIE  := u_MHPVPar("PAR101")
Local cCveMap := ""                               
            
	cCveMap :=AllTrim(u_MHCveMape(cTabIE,cKeyCon)) //Tipo de ausentismo
	IF cCveMap=="IM" .OR. cCveMap=="IA" .OR. cCveMap=="IG"
		Return "2"
	EndIF

return "1"

//Función......: MHP7MoDia 
//Autor  ......: Román Díaz     
//Descripcion..: Función que extrae la relación del septimo día  cuando es falta
//Se usa en ...: Tipos de ausencia RCM 
User Function MHP7MoDia(cKeyCon)
Local cTabIE  := u_MHPVPar("PAR101")
Local cCveMap := ""                               
            
	cCveMap :=AllTrim(u_MHCveMape(cTabIE,cKeyCon)) //Tipo de ausentismo
	IF cCveMap=="F"
		Return "1"
	EndIF

return "2"





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTranCont ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Transforma contenido para tablas numericas                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPTranCont(nEle1,nEle2,nEle3,nEle4,cFmto)
Local cRet :=""	
	cRet:=TransForm(nEle1,cFmto)+TransForm(nEle2,cFmto)+TransForm(nEle3,cFmto)+TransForm(nEle4,cFmto)
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPxFilial ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la filial de la tabla destino si es exclusiva       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPxFilial(cTabPro)
Local cRet := "  "        
             
	IF !Empty(cTabPro)
		IF Empty(_cFilDes)
			cRet:= xFilial(cTabPro)
		ElseIF !Empty(xFilial(cTabPro))
			cRet:= strZero(Val(_cFilDes),2)
		EndIF
	EndIF		

Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPContMNE  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función que hace la relación en el tipo de mnemonicos      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
User Function MHPContMNE(cKeyTab,cKeyCam)

Local cRetCon := " "	

	cMneTip :=U_MHPTipoMNE(cKeyTab)
	cMneTip :=AllTrim(Upper(cMneTip))
	cRetCon := "GetValType('"+cMneTip+"')"

Return Replace(cRetCon,"'",Chr(34))   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTipoMnem  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función que hace la relación de tipos de  mnemonicos       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
User Function MHPTipoMNE(cKeyTab)
Local cRetTip := "F"

	IF (!Empty(cKeyTab))
		Return cRetTip
	EndIF

	cRetTip := "N"
	
Return cRetTip

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLeeAcum ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPLeeAcum(cCveForm)
Local nPos   :=	0

	nPos := aScan(aFrmDeAcum,allTrim(cCveForm))

Return IIF(nPos>9,'1','2')



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDescConc ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPDConc(cCveConc)
Local nPos   :=	0
Local cRet   := " "
	nPos := aScan(aDescConc,{|x| allTrim(x[1])==allTrim(cCveConc)})
    
	IF nPos>0
		cRet:=aDescConc[nPos][2]
	EndIF
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEqiConc ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la clave de concepto equivalente en nomina de M.O.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPEqiConc(cCveConc)
Local nPos   :=	0
Local cRet   := "000"
	nPos := aScan(aConLicen,{|x| allTrim(x[1])==allTrim(cCveConc)})
    
	IF nPos>0
		cRet:=aConLicen[nPos][2]
	EndIF
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEFNacim ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la entidad federativa de nacimiento                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPEFNacim(cCurp)
Local cRet :=  Space(5)
Local cEF  := ""
Local nPos := 0
	IF Empty(cCurp)
		Return cRet
	EndIF

	cEF :=AllTrim(SubStr(cCurp,12,2))
	IF Empty(cEF)
		Return cRet
	EndIF
	nPos:=aScan(aEFNasc,{|x| AllTrim(x[1])== allTrim(cEF)})
	IF nPos>0
		cRet:=AllTrim(aEFNasc[nPos][2])
	EndIF
Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHRePerMap ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la clave de periodo mapeado                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function MHRePerMap(cCvePro,cCveNom,cCvePer)
Local cRet := " "        
Local nPos := 0    
                                                           
Local nPTab  := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam  := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPCve  := GdFieldpos("YZD_CVEHRP",aHeadTra)                              
Local nPMap  := GdFieldpos("YZD_CVEMAP",aHeadTra)                              
Local cCveHRP:= ""                    

Default cCvePro:= "1"
Default cCveNom:= "1"
Default cCvePer:= "2008001" 

	IF valType(cCvePro)=="N"
		cCvePro:= Str(cCvePro)
	EndIF
	IF valType(cCveNom)=="N"
		cCveNom:= Str(cCveNom)
	EndIF
                

	cCveHRP:= allTrim(cCvePro)+"-"+allTrim(cCveNom)+"-"+allTrim(cCvePer)

	nPos := aScan(aTrans,{|x| SubStr(AllTrim(x[nPCam]),4,7) + AllTrim(x[nPCve]) == "_KEYPER" + AllTrim(cCveHRP)})
	
	IF (nPos<=0)
		Return SubSTR(cCvePer,1,4)+IIF(SubSTR(cCvePer,6,2)=='00','01',SubSTR(cCvePer,6,2))
	EndIF             
	         
	cRet:= aTrans[nPos][nPMap]	

Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHMesAcuMap ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna el Año del periodo    mapeado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHAnioPerMap(cCvePro,cCveNom,cCvePer)
Local cRet := " "        
Local aRet := {}
Default cCvePro:= "1"
Default cCveNom:= "1"
Default cCvePer:= "2008001" 
	
	cRet:=u_MHPerMap(cCvePro,cCveNom,cCvePer)

Return subStr(cRet,1,4)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHMesAcuMap ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna el mes de acumulación mapeado en la clave del period³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHMesAcuMap(cCvePro,cCveNom,cCvePer)
Local cRet := " "        
Local aRet := {}
Default cCvePro:= "1"
Default cCveNom:= "1"
Default cCvePer:= "2008001" 
	
	cRet:=u_MHPerMap(cCvePro,cCveNom,cCvePer)

Return subStr(cRet,5,2)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHNPagoPer ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la clave de periodo mapeado                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function MHNumPagoMap(cCvePro,cCveNom,cCvePer)
Local cRet := " "        
Local aRet := {}
Default cCvePro:= "1"
Default cCveNom:= "1"
Default cCvePer:= "2008001" 
	         
	cRet:=u_MHRePerMap(cCvePro,cCveNom,cCvePer)
	aRet:=u_MHPSplit(cRet,"-")
	IF len(aRet)>=2
		cRet:=	aRet[2]
	Else
		cRet:=SubStr(cRet,8,2)
	EndIF

Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPerMap ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la clave de periodo mapeado                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function MHPerMap(cCvePro,cCveNom,cCvePer)
Local cRet := " "        
Local aRet := {}
Default cCvePro:= "1"
Default cCveNom:= "1"
Default cCvePer:= "2008001" 
	         
	cRet:= u_MHRePerMap(cCvePro,cCveNom,cCvePer)
	aRet:=u_MHPSplit(cRet,"-")
	IF len(aRet)>=1
		cRet:=	aRet[1]
	Else
		cRet:=SubStr(cRet,1,6)
	EndIF
Return cRet

                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPRotPer ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna el roteiro correspondiente de acuerdo con Proc y Per³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User function MHPRotPer(cKeyPro,cKeyPer)
Local cRet := ""                           
Local nPos := 0    
Local cRetTmp := ""

	nPos:=aScan(aPerPro,{|x| x[1]==cKeyPro .AND. x[2]==cKeyPer })
	if nPos<=0       
		u_MHPMenLog("Proc:"+cValToChar(cKeyPro)+" Per:"+cKeyPer+" Nom:"+cRet)
		Return ""
	EndIF
              
	
	cRet:=AllTrim(cValToChar(aPerPro[nPos][3]))
        
 
Return cRet





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPFecNac ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la fecha de nacimiento dl empleado de acuerdo al RFC³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHPFecNac(cRFC)
Local cRet := "  /  /  "
Local cAnio:= 0
Local cMes:= 0
Local cDia:= 0


	IF Empty(cRFC)
		Return cToD(cRet)
	EndIF

	cRFC:=SubStr(cRFC,5,6)
	
	IF Empty(cRFC)
		Return cToD(cRet)
	EndIF

	cAnio:= Val(SubStr(cRFC,1,2))
	cMes := Val(SubStr(cRFC,3,2))
	cDia := Val(SubStr(cRFC,5,2))

    IF cMes<=0 .or. cDia<=0 .Or. cMes>12 .Or. cDia>31
		Return cToD(cRet)
	EndIF

	if cAnio < 25
		cAnio+=2000
	Else
		cAnio+=1900
	EndIF

Return sToD(cValToChar(cAnio) + strzero(cMes,2) + strzero(cDia,2))
	         
	
	






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPNumCInf   Retorna el valor de infoavit a descontar      ³±±
±±³Función   ³ MHPLeeDFInf  Func que lee informacion de datos fijos       ³±±
±±³Función   ³ MHPImpInf    Retorna el valor de infoavit a descontar      ³±±
±±³Función   ³ MHPTipInf    Retorna el tipo de descuetno infonavit        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPNumCInf()//(cRegInf,cRegDat)
Local cRet:=""

	IF Empty(M->EMP_REGINF)
		IF !Empty(pPAR005)
			cRet:=&('M->DA_'+pPAR005)	
		EndIF
	Else
		cRet:=M->EMP_REGINF
	EndIF
Return Alltrim(cRet)
//Lee datos fijos de infonavit
User Function MHPLeeDFInf(nKeyEmp,nKeyPro,cRegInf,cRegDa)
Local cStrSql
Local cTabTmp //:= CriaTrab(Nil,.F.)
Local cCvesCon:=""
Local cConPor := AllTrim(u_MHPVPar("PAR006"))
Local cConCou := AllTrim(u_MHPVPar("PAR007"))
Local cNumCred:=u_MHPNumCInf()//cRegInf,cRegDa)

	pValInf := 0
	pTipInf := ""

    IF Empty(cNumCred)
		Return 0
	EndIF

    IF Empty(cConCou) .Or. Empty(cConPor)
		Return 0
	EndIF

	IF valType(nKeyEmp)=="N"
		nKeyEmp:=cValToChar(nKeyEmp)
	EndIF

	IF valType(nKeyPro)=="N"
		nKeyPro:=cValToChar(nKeyPro)
	EndIF
	

	IF !Empty(cConPor)
		cCvesCon+="'"+cConPor+"',"
	EndIF
	IF !Empty(cConCou)
		cCvesCon+="'"+cConCou+"',"
	EndIF

	cCvesCon:=subStr(cCvesCon,1,Len(cCvesCon)-1)

	cStrSql := "SELECT DFI_KEYCON,DFI_IMPORT "
	cStrSql += " FROM nmlodfij "
	cStrSql += " WHERE dfi_keyemp = " + nKeyEmp
	cStrSql += "   AND dfi_keypro = " + nKeyPro
	cStrSql += "   AND dfi_keycon IN (" +cCvesCon +")"

	cTabTmp := U_MHPQuery(cStrSql,"HRP")

	IF (cTabTmp)->(eof())      
		(cTabTmp)->( dbCloseArea() )
		return 0
	EndIF
	
	IF cConPor==(cTabTmp)->DFI_KEYCON
		pTipInf:="1"
	Else
		pTipInf:="2"
	EndIF

	pValInf:=(cTabTmp)->DFI_IMPORT
	(cTabTmp)->( dbCloseArea() )


Return pValInf

//Retorna el valor de infonavit 
User Function MHPImpInf()
return pValInf
//Retorna el valor de infonavit 
User Function MHPTipInf()

return pTipInf
//Retorna la fecha de infonavit 
User Function MHPFecInf()
Local cFec := ""
Local cRet := ""
Local cVal := ""
Local cNum := ""
Local cEmpl:= ""
Local aFec := {}
Local nDia := 0	
Local nMes := 0
Local nAnn := 0

	IF Empty(pPAR008)
		Return cRet
	endIF

	

	cFec:=AllTrim(&('M->DA_'+pPAR008))
	cRet:=cFec
	cNum:=u_MHPNumCInf()
	cEmpl := cEmpl:=M->EMP_KEYEMP
	IF empty(cRet)
		IF !Empty(cNum)
			u_MHPMenWarning(cEmpl,"No tiene fecha de crédito infonavit cuando tiene número de crédito")
		EndIF
		Return cToD('  /  /  ')
	EndIF

	cRet:=allTrim(cRet)
	IF Len(cRet)<8 .Or. Len(cRet)>10
		u_MHPMenWarning(cEmpl,"Fecha de crédito infonavit incorrecta (Fecha:"+cFec+") Formato:ddMMyyyy o dd/MM/yyyy")
		Return cToD('  /  /  ')
	EndIF

	IF "/"$cRet
		aFec:=u_MHPSplit(cRet,"/")
	    IF Len(aFec)<>3
			u_MHPMenWarning(cEmpl,"Fecha de crédito infonavit incorrecta (Fecha:"+cFec+") Formato:ddMMyyyy o dd/MM/yyyy")
			Return cToD('  /  /  ')
		EndIF
		nDia := Val(aFec[1])
		nMes := Val(aFec[2])
		nAnn := Val(aFec[3])
	Else
		
		nDia := Val(SubStr(cRet,1,2))
		nMes := Val(SubStr(cRet,3,2))
		nAnn := Val(SubStr(cRet,5,4))
	EndIF

	IF (nDia<=0 .Or. nDia>31 .Or. nMes<=0 .Or. nMes >12 .Or. nAnn<=1900 .Or. nAnn>2050)
		u_MHPMenWarning(cEmpl,"Fecha de crédito infonavit incorrecta (Fecha:"+cFec+") Formato:ddMMyyyy o dd/MM/yyyy")
		Return cToD('  /  /  ')
	EndIF
	
	cRet:=sToD(cValToChar(nAnn)+strZero(nMes,2)+strZero(nDia,2))
	IF Empty(cRet)
		u_MHPMenWarning(cEmpl,"Fecha de crédito infonavit incorrecta (Fecha:"+cFec+") Formato:ddMMyyyy o dd/MM/yyyy")
		Return cToD('  /  /  ')
	EndIF


Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTPSAL     Retorna el valor de infoavit a descontar      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPTPSAL(nSalMes,nSalDia,nSalHor)//(cRegInf,cRegDat)
Local cRet
Local cTS:="M"
Local nPos:=0
Local cPrc:=M->EMP_KEYPRO
	IF Empty(cPrc)
		Return 0
	EndIF
	IF valType(cPrc)=="N"
		cPrc:=cValToChar(cPrc)
	EndIF

	nPos:=aScan(aInfProc,{|x| AllTrim(x[1])== AllTrim(cPrc)})

	IF nPos>0
		cTS:=aInfProc[nPos][2]
	EndIF

	IF cTS=='H'
		Return nSalHor
	ElseIF cTS=='D'
		Return nSalDia
	EndIF
	
Return nSalMes


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDiaDisf   Retorna los dias de vacaciones disfrutados    ³±±
±±³Función   ³ MHPVacDisf   Retorna los dias de vacaciones restandolos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHPDiaDisf(cKeyEmp,cKeyCon)
Local nRet := 0
Local cTabTmp //:= CriaTrab(Nil,.F.)
Local cStrSql:= ""

	IF Empty(cKeyEmp) .or. Empty(cKeyCon)
		Return nRet
	EndIF

	IF valType(cKeyEmp)=="N"
		cKeyEmp:=cValToChar(cKeyEmp)
	EndIF

	cStrSql:="Select SUM(TRP_DURACI-TRP_SALNOM) DIAS from MOLOTRPR "
	cStrSql+=" WHERE trp_keyemp = "+ cKeyEmp
	cStrSql+="   AND trp_keycon = '"+ cKeyCon+"'"
	
	//Alert(cStrSql)
	cTabTmp := U_MHPQuery(cStrSql,"HRP")

	IF (cTabTmp)->(eof())       
		(cTabTmp)->( dbCloseArea() )
		return 0
	EndIF
	
	nRet:=(cTabTmp)->DIAS

	(cTabTmp)->( dbCloseArea() )
	
Return nRet
//Retorna los días de vacaciones disfrtuados 
User Function MHPVacDisf(nDiasDisp)
Local nRet := 0
	
	//Si los dias disponibles son mayores que los disfrutados se toman los disfrutados
	IF nDiasDisp>pVacDisf
		nRet := pVacDisf
		pVacDisf:=0
		
	Else  //Si nDiasDisp<=pVacDisf  se toman los DiasDisponibles y se restan a los disfrutados 

		nRet:=nDiasDisp	
		pVacDisf:=pVacDisf-nDiasDisp
		
	EndIF


Return nRet
//Retorna el número de secuencia para incidencias
User Function MHPSQInc()
Return cValTOChar(pSecInc)

//Retorna el número de instrucción de una formula
User Function MHPSqForm()
Return strZero(pSqForm,6)

//Retorna el número de documento si el PRE_REFERE esta vacio
user Function MHPNDocPre(cRef)
local cRet := ""

	IF Empty(cRef)
		pNDocPre += 1
		cRet:=strZero(pNDocPre,6)
	ElseIF u_MHPEsNumero(cRef)
		cRet:=strzero(val(cRef),6)
	Else
		pNDocPre += 1
		cRet:=strZero(pNDocPre,6)
	EndIF

return cRet

//Retorna el número de instrucción de una formula
User function MHPSqMov()
	IF pNMov==58
		pNMov:=65
    ElseIF pNMov>=91
		pNMov:=49
	EndIF
	pSecMov:=Chr(pNMov)
Return pSecMov

User Function MHPValDD(NumDat,Valor,CamDes)
	

Return ""


User Function MHPDpFile(cFile)
	IF File(cFile+OrdBagExt())
		FErase(cFile+OrdBagExt())
	ElseIf File(cFile+".tdc")
		FErase(cFile+".tdc")
	ElseIf File(cFile+".dbf")
		FErase(cFile+".dbf")
	ENDIF
	
Return 


#include "PLSMGER.CH"                                                                                 
#Include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSUA400
PTU - A400 - Movimentacao Cadastral de RDA
@author Thiago Machado Correa
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function PLSUA400()

Local   cNomArq := ""
Local   cPasta  := "\PTU\"
Local   cPerg   := padr("PLSU04",10)
Local 	lGera450:=.F.
Private lGuiMed	 := .F.
Private Inclui   := .T.
Private lImpostos:= .F.
Private cUniOri
Private cUniDes
Private cRdaIni
Private cRdaFim
Private dDatGer
Private cEmpIni
Private cEmpFin
Private cEmpAtu
Private cTipEnv     
Private cCodLay   := ""
Private cGuiMed	:= ""
Private cTpPrest:= ""
Private aTipEnv := {"A","M","P"}
Private n_TOT_R302     :=0
Private n_TOT_R304     :=0
Private n_TOT_INCL     :=0
Private n_TOT_EXC      :=0
Private n_TOT_ALT      :=0
Private n_TOT_TPPLANO  :=0
Private n_TOT_R305     :=0
Private n_TOT_R306     :=0
Private n_TOT_R307     :=0
Private aEspec := {{"00","00"," "," ","","","","","","","","","000"},{"00","00"," "," ","","","","","","","","","000"}} //criado 5 campos a mais no array: BBF_NRESP2, BBF_CDATU2, BBF_POSGRA, BBF_GRADU e BBF_PPRCER
Private l402Valid      := .T.
Private l403Valid      := .T.
Private l404Valid      := .T.
Private l405Valid      := .T.
Private l406Valid      := .F.
Private l407Valid      := .F.
Private cPresta        := ""
Private cLocAte        := ""
Private cCodInt        := ""
Private cTipLoc        := ""
Private aGrpSer        := {}
Private nQtdGrpSer     := 1
Private aStru          := {}
Private aStr2          := {}
Private aStr3          := {}
Private aStr4          := {} 
Private aStr6          := {}
PRIVATE cNomDir		   := Space(70)	
PRIVATE cCrmDir		   := Space(15)
PRIVATE cUFCDir		   := Space(02)
PRIVATE cTipRed        := '0'
PRIVATE cTipGrad	   := '0'	
PRIVATE	cSgCDir        := Space(12)
PRIVATE aCriticas 	   := {}
PRIVATE aCabec    	   := { {"Descrição","@!",800},{"Descrição","@!",0} }
PRIVATE aTitEsp 	   := {{.F.,.F.},{.F.,.F.}}
PRIVATE cCodLoc        := ""
PRIVATE cDatAtu        := Space(8)
PRIVATE cDtBloI        := Space(8)
PRIVATE cDtBloF        := Space(8)
    

PRIVATE cBAUName := RetSQLName("BAU") //Redes de Atendimento (RDA)
PRIVATE cBAWName := RetSQLName("BAW") //Operadoras da Rede Atendimento
PRIVATE cBB8Name := RetSQLName("BB8") //Locais Atendimento/Rede Atend.
PRIVATE cB0GName := RetSQLName("B0G") //Locais Atendimento/Rede Atend.
PRIVATE cTipOpe  := GetNewPar("MV_PLSTPIN","OPE")
PRIVATE	lImpBloq := .F.
PRIVATE cDirNov       
PRIVATE cNomArq2
PRIVATE NTOTR452  := 0  
PRIVATE lGera408  := .T.
PRIVATE lGera410  := .f.
PRIVATE nTotal408 := 0
PRIVATE nBB8Tot	  := 0
PRIVATE nImpBB8	  := 0
aadd(aStru,{"REDEREF","C",5,0})
aadd(aStru,{"DESREF","C",40,0})
aadd(aStr2,{"GRPSER","C",3,0})
aadd(aStr2,{"ATELOC","C",3,0})
AADD(aStr2,{"CODPRE","C",6,0})  
aadd(aStr3,{"CODIMP","C",2,0})
aadd(aStr3,{"VALOR","C",5,0})
AADD(aStr4,{"CGC","C",15,0})
AADD(aStr4,{"ACREDI","C",05,0})
AADD(aStr4,{"NIVEL","C",01,0}) 
AADD(aStr4,{"REFEND","C",02,0})    
AADD(aStr6,{"IDSUBST","C",1,0})
AADD(aStr6,{"CNPJCPF","C",15,0})     
AADD(aStr6,{"DATINI","C",8,0})
AADD(aStr6,{"MOTEXC","C",2,0})       
AADD(aStr6,{"NVLEXC","C",2,0})
AADD(aStr6,{"REDEEXC","C",4,0})
AADD(aStr6,{"DATEXC","C",8,0})
AADD(aStr6,{"PLANEXC","C",20,0})
AADD(aStr6,{"ENDEXC","C",2,0})     

BAU->(DbSetOrder(1)) // RDA
BB8->(DbSetOrder(1)) // Local de Atendimento da RDA
BIN->(DbSetOrder(1)) // Grupo de Servico por RDA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica/Inclui barra no final do diretorio.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Right(cPasta,1) # "\"
	cPasta += "\"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza SX1																						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza SXB																						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSXB()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas																						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte(cPerg,.T.)
	
    cUniOri := mv_par01
    cUniDes := mv_par02
    cRdaIni := mv_par03
    cRdaFim := mv_par04
    cDtBloI := DtoS(mv_par05)
    cDtBloF := DtoS(mv_par06)
    dDatGer := dDataBase 
    cDirNov := mv_par07
    cTpPrest:= alltrim(mv_par09)//tipos de prestadores que devem ser enviados
 	lGuiMed := (mv_par10 == 1) 		//Imprime RDA com o campo BAU_GUIMED = "Nao"    
 	lImpBloq:= (mv_par11 == 1)
 	cCodLay := mv_par12
 	lImpostos:=(mv_par13 == 1)  //Imprime registro R407 Impostos
 	lGera450:=(mv_par14 == 1)  //Gera os registros 450
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o nome do arquivo do 400					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cNomArq := "C"+Substr(DtoS(dDataBase),7,2)+Substr(DtoS(dDataBase),5,2)+Substr(DtoS(dDataBase),3,2)+"."+Substr(cUniOri,2,3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o nome do arquivo	do	450				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    cNomArq2 := "C1"+Substr(DtoS(dDataBase),7,2)+Substr(DtoS(dDataBase),5,2)+Substr(DtoS(dDataBase),3,2)+"."+Substr(cUniOri,2,3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a query							 				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	UA400Qry(lImpBloq)   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se tem registro					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If EOF()
   		MsgStop("Nenhum registro encontrado para os parametros informados.")   
    Else 
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Como inicio no R401, posiciono na operadora origem  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
		BA0->(DbSeek(xFilial("BA0")+cUniOri)) 
		  		 
        PlsPTU(mv_par12,cNomArq,cDirNov)
    EndIf                       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha a query								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DBSelectArea("TMP")
    DBCloseArea()                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando o arquivo 450Fecha a query				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
    If lGera450
       Gera450Ptu()
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe tela com inconsistencias encontradas durante o processo...    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par08 == 1
		If Len(aCriticas) > 0
			PlsCriGen(aCriticas, aCabec, "Log de Geração...")
		Endif
	Endif
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} UA400Qry
Selecao dos registros
@author Thiago Machado Correa
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Static Function UA400Qry(lImpBloq)
Local cQuery   := ""                                                                 
DEFAULT lImpBloq:= .F.       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT BAU.R_E_C_N_O_, BAU.BAU_CODIGO CODIGO, BAW.BAW_CODINT CODINT, BB8.BB8_CODLOC CODLOC, BB8.BB8_LOCAL TIPLOC "
If BAU->(FieldPos("BAU_RDASUB")) > 0
	cQuery += ", BAU.BAU_DATBLO DATBLO, BAU.BAU_RDASUB RDASUB "
Endif

cQuery += "FROM " 	+ cBAUname + " BAU, "	
cQuery += 		  	+ cBAWname + " BAW, "
cQuery += 			+ cBB8name + " BB8  "
cQuery += "WHERE BAU.BAU_FILIAL = '" + xFilial("BAU") + "' "
cQuery += "  AND BAU.BAU_TIPPRE <> '" + cTipOpe + "' "
cQuery += "  AND BAU.BAU_CODIGO >= '" + cRdaIni + "' "
cQuery += "  AND BAU.BAU_CODIGO <= '" + cRdaFim + "' " 
cQuery += "  AND (	BAU.BAU_RECPRO <> '1' AND BAU.BAU_COPCRE <> '2' OR " //Mudanca Versao 5.0 - considera todos os cooperados ativos e inativos
cQuery += "      (BAU.BAU_DATBLO = '        '" 
If lImpBloq
	cQuery += " OR BAU.BAU_DATBLO  BetWeen '"+ cDtBloI +"' AND '"+ cDtBloF + "'"
EndIf
cQuery += ")) AND BAU.D_E_L_E_T_ <> '*' "
cQuery += "  AND BAW.BAW_CODIGO = BAU.BAU_CODIGO "
cQuery += "  AND BAW.BAW_FILIAL = '" + xFilial("BAW") + "' "
cQuery += "  AND BAW.BAW_CODINT = '" + cUniOri + "' "
cQuery += "  AND BAW.D_E_L_E_T_ <> '*' "
cQuery += "  AND BB8.BB8_FILIAL = '" + xFilial("BB8") + "' "
cQuery += "  AND BB8.BB8_CODIGO = BAU.BAU_CODIGO "
cQuery += "  AND BB8.BB8_GUIMED <> '0' "
cQuery += "  AND (BB8.BB8_DATBLO = ' ' "
If lImpBloq
	cQuery += " OR BB8.BB8_DATBLO  BetWeen '"+ cDtBloI +"' AND '"+ cDtBloF + "'"
EndIf
cQuery += ") AND BB8.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY BAU.BAU_CODIGO, BB8.BB8_CODLOC "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.F.,.T.)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} A400UrgeEmer
Retorna se o prestador atende urengecia/emergencia para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400UrgeEmer()    
Local cRetorno

	If A400VeTipPre() $ "01#03#05#06#07#08"
		cRetorno := "N"
	ElseIf A400VeTipPre() == "12" .And. cCodLay >= "A400D"
		cRetorno := "S"
	Else
		If BAU->BAU_URGEME == "1"
			cRetorno := "S"
		Else
			cRetorno := "N"
		Endif
	Endif

Return cRetorno


//-------------------------------------------------------------------
/*/{Protheus.doc} A400TPEst
Retorna tipo de classe para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400TPEst()    
Local cRetorno

	If BAU->BAU_CLAEST == "1"
		If A400VeTipPre() == "02"
			cRetorno := "1"
		Else
			cRetorno := " "
		Endif
	ElseIf BAU->BAU_CLAEST == "2"
		If A400VeTipPre() $ "03#04#06#10#11"
			cRetorno := "2"
		Else
			cRetorno := " "
		Endif
	ElseIf BAU->BAU_CLAEST == "3"
		If A400VeTipPre() $ "01#03#04#05#06#07#08#10#11"
			cRetorno := "3"
		Else
			cRetorno := " "
		Endif
	Endif	
Return cRetorno              


//-------------------------------------------------------------------
/*/{Protheus.doc} A400DtOpc
Retorna data do opcional para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400DtOpc()    
Local cRetorno

	If 	dDatGer > stod("20081231")
		cRetorno := BAU->BAU_CNES
	Else
		If Empty(BAU->BAU_CNES)
			cRetorno := " "
		Else
			cRetorno := BAU->BAU_CNES
		Endif			
	Endif

Return cRetorno
                      
        
//-------------------------------------------------------------------
/*/{Protheus.doc} A400DtIniCont
Retorna data inicio para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400DtIniCont()
Local cRetorno := ""
If BAU->BAU_RECPRO == "1"
	cRetorno := PADR('',8)
Else
If BAU->BAU_COPCRE == "2" // Credenciado/Cooperado

	If BAU->BAU_CLAEST == "1" .or. BAU->BAU_CLAEST == "2"
		If (BAU->BAU_DTINCT) >= stod("20030707")
			cRetorno := padr(dtos(BAU->BAU_DTINCT),8)
		else
			cRetorno := padr('',8)			
		Endif
	ElseIf BAU->BAU_CLAEST == "3"
		If (BAU->BAU_DTINCT) >= stod("20031201")
			cRetorno := padr(dtos(BAU->BAU_DTINCT),8)
		else
			cRetorno := padr('',8)
		Endif
	Endif	
Else
    cRetorno := padr('',8)			
EndIf	                            
EndIf

Return cRetorno


//-------------------------------------------------------------------
/*/{Protheus.doc} A400VeTipPre
Retorno o tipo de prestador para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400VeTipPre()
LOCAL cRet := STRZERO(VAL(POSICIONE("BAG",1,XFILIAL("BAG")+BAU->BAU_TIPPRE,"BAG_CODPT")),2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NR_CRM_DIRETOR_TEC = Número do CRM do Diretor Técnico da entidade de saude. ³
//³ NM_DIRETOR_TECNICO = Nome do Diretor Técnico da entidade de saude 		    ³
//³ 																			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BAU->(FieldPos("BAU_SIGDIR")) > 0
	Do Case
		Case BAU->BAU_SIGDIR == '1'
			cSgCDir := PadR("CRAS",12)
		Case BAU->BAU_SIGDIR == '2'
			cSgCDir := PadR("COREN",12)	
		Case BAU->BAU_SIGDIR == '3'
			cSgCDir := PadR("CRF",12)	
		Case BAU->BAU_SIGDIR == '4'
			cSgCDir := PadR("CRFA",12)	
		Case BAU->BAU_SIGDIR == '5'
			cSgCDir := PadR("CREFITO",12)	
		Case BAU->BAU_SIGDIR == '6'
			cSgCDir := PadR("CRM",12)	
		Case BAU->BAU_SIGDIR == '7'
			cSgCDir := PadR("CRV",12)	
		Case BAU->BAU_SIGDIR == '8'
			cSgCDir := PadR("CRN",12)		
		Case BAU->BAU_SIGDIR == '9'
			cSgCDir := PadR("CRO",12)		
		Case BAU->BAU_SIGDIR == '10'
			cSgCDir := PadR("CRP",12)		
		OtherWise 
			cSgCDir := PadR("OUT",12)
	EndCase
EndIf
	
cNomDir := IIf(Empty(BAU->BAU_DIRTEC),Space(70),BAU->BAU_DIRTEC)
cCrmDir := IIf(Empty(BAU->BAU_DIRREG),Space(15),BAU->BAU_DIRREG)

If BAU->(FieldPos("BAU_UFCDIR")) > 0
	cUFCDir := IIf(Empty(BAU->BAU_UFCDIR),Space(02),BAU->BAU_UFCDIR)
EndIf

If BAU->(FieldPos("BAU_TIPRED")) > 0
	cTipRed := IIf(Empty(BAU->BAU_TIPRED),'0',BAU->BAU_TIPRED)
EndIf
  
Return cRet
                        


//-------------------------------------------------------------------
/*/{Protheus.doc} A402Inicio
Gera registro A402
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A402Inicio()
LOCAL lFlag400
LOCAL cSQL	:= ""
LOCAL nFor  := 0  
LOCAL nAliqISS := 0
LOCAL aImpostos := {}   
LOCAL aAreaBAU  := {}
LOCAL cCodRDA   := ""
LOCAL cDtIni                   
LOCAL lTemCps   := B7O->(FieldPos('B7O_PLAEXC')) > 0 
LOCAL lTemPrs   := B7O->(FieldPos('B7O_PRESUB')) > 0  
LOCAL aABAU     := {}


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera Variaveis		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	l402Valid := .T.
	l403Valid := .T.
	l404Valid := .T.
	l405Valid := .T.
	l406Valid := .F.
	l407Valid := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variaveis							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cPresta   := TMP->CODIGO
	cLocAte   := TMP->CODLOC
	cCodInt   := TMP->CODINT
	cTipLoc   := TMP->TIPLOC
	
	//Posiciona BAU
    If (! BAU->(MsSeek(xFilial("BAU")+cPresta))) .and. l402Valid 
        Aadd(aCriticas, {"BAU nao encontrado: " + cPresta,""} )
		l402Valid := .F.    	    
	Else                
		If BAU->(FieldPos("BAU_GUIMED")) > 0
		    If lGuiMed .Or. BAU->BAU_GUIMED <> "0"
		        cGuiMed := If(BAU->BAU_GUIMED <> "0","S","N") // Se BAU_GUIMED estiver vazio considero como NAO
		    Else	    
		    	Aadd(aCriticas, {"BAU_GUIMED esta como Não do prestador: " + cPresta,""} )
		    	l402Valid := .F.    	    			
		    EndIf
		EndIf
    EndIf               
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Novo campo de Data de Atualizacao PTU 6.2                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           
    If BAU->(FieldPos("BAU_DATATU")) > 0            
	    cDatAtu := Dtos(BAU->BAU_DATATU)
	EndIf    
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario QUALIFICAÇÃO DOS PRESTADORES 408   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("R08") > 0
	   R08->(DbCloseArea())
	EndIf   
	cNomAr8	 := CriaTrab( aStr4, .T. )
	DbUseArea(.T.,,cNomAr8,"R08",.T.)
	DbSelectArea("R08")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario para gravar as Redes Referenciadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("R04") > 0
	   R04->(DbCloseArea())
	EndIf   
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Gera registro A404 Impostos                                ³
	//³ Cria arquivo temporario para gravar os Grupos de Servicos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNomAr1	 := CriaTrab( aStr2, .T. )
	DbUseArea(.T.,,cNomAr1,"R04",.T.)
	DbSelectArea("R04")

  	R04->(DbCreateInd(cNomAr1,"CODPRE+ATELOC+GRPSER",{|| CODPRE+ATELOC+GRPSER }))
	R04->(DbSetorder(1))
	
	//Posiciona Grupos de Servicos x RDA						   
	If ! BIN->(MsSeek(xFilial("BIN")+cPresta+cCodInt)) .And. !(BAU->BAU_TIPPRE $ 'MED')
         PlsPtuLog("Prestador 'BAU' sem nenhum grupo de servico 'BIN': " + cPresta,"plsptu400.log")
	      Aadd(aCriticas, {"Prestador 'BAU' sem nenhum grupo de servico 'BIN': " + cPresta,""} )
	 	  l402Valid := .F.
	Else
		While (xFilial("BIN")+cPresta+cCodInt)==(BIN->BIN_FILIAL+BIN->BIN_CODIGO+BIN->BIN_CODINT) .and. BIN->(!Eof())
	  		If BB8->(DbSeek(BIN->BIN_FILIAL+BIN->BIN_CODIGO+BIN->BIN_CODINT+BIN->BIN_CODLOC))
		 	   If BB8->(BB8_GUIMED)<>"0"
					R04->(Reclock("R04",.T.))
					R04->GRPSER := BIN->BIN_CODGRU                 
					R04->ATELOC := BIN->BIN_CODLOC   
	   			R04->CODPRE := cPresta 
	   			R04->(MsUnlock())
	   		Endif	
   		Endif	
		   BIN->(DBSKIP())
		Enddo
	Endif
	
	R04->(DbGoTop())  

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Gera registro A405 Impostos                                ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("R05") > 0
	   R05->(DbCloseArea())
	EndIf                 
	
	cNomAr2	 := CriaTrab( aStru, .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registra no log								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbUseArea(.T.,,cNomAr2,"R05",.T.)
	R05->(DbCreateInd(cNomAr2,"REDEREF",{|| REDEREF }))
	R05->(DbSetorder(1))

	DbSelectArea("R05")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta registro da Redes Referenciadas Rde basica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cSQL := "SELECT B0G_ABRRED, B0G_CODREF, B0G_DESCRI FROM "
    cSQL += RetSqlName("B0G")+" WHERE "
    cSQL += "B0G_FILIAL = '"+xFilial("B0G")+"' AND "
    cSQL += "B0G_CODRDA = '"+BAU->BAU_CODIGO+"' AND "
    cSQL += "D_E_L_E_T_ = ' ' "
    cSQL += "ORDER BY B0G_ABRRED, B0G_CODREF "      
    
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"B0GTMP",.F.,.T.)
	
    If B0GTMP->(Eof())
        If (BAU->(DbSeek(xFilial("BAU")+cPresta))) 
       		If BAU->BAU_COPCRE <> '1'
       			AADD(aCriticas, {"Abrangencia de rede de atendimento 'B0G' nao encontrado: " + cPresta,""} )
       			l402Valid := .F.    	    
       		EndIf	
		EndIf		
    Endif    
    While !B0GTMP->(Eof())
	    R05->(Reclock("R05",.T.))         
	   	R05->REDEREF := B0GTMP->B0G_ABRRED+StrZero(Val(B0GTMP->B0G_CODREF),2)+Space(1)				
  		R05->DESREF  := B0GTMP->B0G_DESCRI
	  	R05->(MsUnlock())     
	  	B0GTMP->(dbSkip())			     
    EndDo                                 
    B0GTMP->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio do Arquivo							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	R05->(DbGoTop())  
	                                                                                             
	If !Empty(cTpPrest)
		If !(STRZERO(VAL(POSICIONE("BAG",1,XFILIAL("BAG")+BAU->BAU_TIPPRE,"BAG_CODPT")),2) $ cTpPrest)
			Aadd(aCriticas, {"BAU nao processado: " + BAU->BAU_CODIGO,""} )
			l402Valid := .F.
		Endif      
	Else
		If R04->(Eof()) .And. !(STRZERO(VAL(POSICIONE("BAG",1,XFILIAL("BAG")+BAU->BAU_TIPPRE,"BAG_CODPT")),2) $ '01,05')    
	        Aadd(aCriticas, {"BAU nao processado: " + BAU->BAU_CODIGO,""} )
		    l402Valid := .F.
		Endif
    Endif
        
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Gera registro A407 Impostos                                ³
    //³ Cria arquivo temporario para gravar os impostos            ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNomAr3	 := CriaTrab( aStr3, .T. )
	If Select("R07") > 0
	    R07->(DbCloseArea())
    EndIf   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registra no log                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbUseArea(.T.,,cNomAr3,"R07",.T.)
	DbSelectArea("R07")
	R07->(DbCreateInd(cNomAr3,"CODIMP",{|| CODIMP }))
	R07->(DbSetorder(1))
	                
	l407Valid := .F. //Reinicializa variavel de controle 
	nAliqISS  :=  0
    If lImpostos
        DbSelectArea("SA2")
        DbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
        If SA2->(DbSeek(xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))  
            DbSelectArea("SED")
            DbSetOrder(1)//ED_FILIAL+ED_CODIGO
            If SED->(DbSeek(xFilial("SED")+SA2->A2_NATUREZ))   
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	        //³ Monta Array com as aliquotas                               ³
         	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         	    //ISS
         	    If SA2->A2_RECISS <> "1" .And. SED->ED_CALCISS == "S"    
         	        nAliqISS := GetNewPar("MV_ALIQISS",0)
         	        If nAliqISS > 0 
         	            aadd(aImpostos,{"01",StrZero(nAliqISS*100,5)})    
         	        EndIf    
         	    EndIf
                 
                //INSS
                If  SA2->A2_RECINSS == "S" .And. SED->ED_CALCINS == "S"
                    aadd(aImpostos,{"02",StrZero(SED->ED_PERCINS*100,5)})      
                EndIf
                    
                //IRRF 
                If SED->ED_CALCIRF == "S"
                    aadd(aImpostos,{"03",StrZero(SED->ED_PERCIRF*100,5)}) 
                EndIf
                
                //PIS
                If SA2->A2_RECPIS <> "1"  .And. SED->ED_CALCPIS == "S"  
                    aadd(aImpostos,{"04",StrZero(SED->ED_PERCPIS*100,5)})
                EndIf   
                
                //COFINS
                If SA2->A2_RECCOFI <> "1" .And. SED->ED_CALCCOF == "S" 
                    aadd(aImpostos,{"05",StrZero(SED->ED_PERCCOF*100,5)})
                EndIf
                
                //CSSL
                If SA2->A2_RECCSLL <> "1" .And. SED->ED_CALCCSL == "S"
                    aadd(aImpostos,{"06",StrZero(SED->ED_PERCCSL*100,5)}) 
                EndIf 
                   
                If len(aImpostos) > 0 
                    
                    For nFor := 1 to len(aImpostos) 
	                   R07->(Reclock("R07",.T.))
	                       R07->CODIMP := aImpostos[nFor][1]
	                       R07->VALOR  := aImpostos[nFor][2]
	                   R07->(MsUnlock())
                    Next 
                    R07->(DbGoTop())
                    l407Valid := .T. 
                    
                    If (! R07->(Eof())) .and. l402Valid  
                        PlsPtuLog("Alias R07 CRIADO","plsptu400.log")
                    Endif
                EndIf 
            EndIf
        EndIf
    EndIf    
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Gera registro A406 Exclusao                                ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("R06") > 0
	   R06->(DbCloseArea())
	EndIf                 
	
	cNomAr6	 := CriaTrab( aStr6, .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registra no log								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbUseArea(.T.,,cNomAr6,"R06",.T.)
	R06->(DbCreateInd(cNomAr6,"CNPJCPF",{|| CNPJCPF }))
	R06->(DbSetorder(1))

	DbSelectArea("R06")
	
	//Alimenta Especialidades da RDA
	If l402Valid
		l402Valid := A400EncEsp()
		If !l402Valid
			AADD(aCriticas, {"Verificar Tipo Prestador/ Especialidade para gerar R402: " + cPresta,""} )
       	Endif		
	Endif
	
	// Verifica se RDA Bloqueado para Gerar R406
	If BAU->(FieldPos("BAU_RDASUB")) > 0 .And. l402Valid

		If !Empty(BAU->BAU_RDASUB) .Or. (!Empty(dTos(BAU->BAU_DATBLO)) .And. (cDtBloI <= dTos(BAU->BAU_DATBLO) .And. cDtBloF >= dTos(BAU->BAU_DATBLO)))
			l406Valid := .T.  
		EndIf
	 	If PLSALIASEX("B7O")
	 		B7O->(DbSetOrder(1))
	 		If B7O->(DbSeek(xFilial("B7O")+BAU->BAU_CODIGO))    
	 		    	 
	 			l406Valid := .T.
	 			cCodRDA  := BAU->BAU_CODIGO
	 			aAreaBAU := BAU->(GetArea()) 
	 			cDtIni   := dTos(BAU->BAU_DATBLO+1)
	  						
	 			BAU->(DbSetOrder(1))
	 			While B7O->(B7O_FILIAL+B7O_CODRDA )== xFilial("B7O")+cCodRDA .And. !B7O->(Eof())
	 			  
	 			  	R06->(Reclock("R06",.T.))  		 		
					
					If lTemCps
					
						If lTemPrs                       
							aABAU    := BAU->(GetArea())					
							If BAU->(DbSeek(xFilial("BAU")+B7O->B7O_PRESUB))

								R06->CNPJCPF 	:= Strzero(Val(BAU->BAU_CPFCGC),15)    
							EndIf                                                       
							
							RestArea(aABAU)  		
                        Else
                        	R06->CNPJCPF 	:= Strzero(Val(BAU->BAU_CPFCGC),15)    
						EndIf
						R06->IDSUBST   	:= Iif(Empty(B7O->B7O_PRESUB),'N','S')
						R06->DATINI 	:= cDtIni  
						R06->MOTEXC 	:= IIf(!Empty(BAU->BAU_EXCEDI),BAU->BAU_EXCEDI,"00") 
						R06->NVLEXC  	:= Iif(Empty(B7O->B7O_NVEXC),'01',B7O->B7O_NVEXC) 
						R06->REDEEXC	:= B7O->B7O_REDEXC
						R06->DATEXC		:= Iif(!Empty(R06->IDSUBST) .And. Empty(B7O->B7O_DTBLOQ), DToS(BAU->BAU_DATBLO+1) ,DToS(B7O->B7O_DTBLOQ))
						R06->PLANEXC	:= B7O->B7O_PLAEXC 
						R06->ENDEXC		:= Iif(Empty(B7O->B7O_ENDEXC),'00',B7O->B7O_ENDEXC)
						
					Else
					
						If BAU->(DbSeek(xFilial("BAU")+B7O->B7O_PRESUB))
						
				 			R06->(Reclock("R06",.T.))         
				 			R06->IDSUBST   	:= "S"
							R06->CNPJCPF 	:= Strzero(Val(BAU->BAU_CPFCGC),15)  
							R06->DATINI 	:= cDtIni  
							R06->MOTEXC 	:= "00" 
							
							                
			 			EndIf
			 			
						R06->NVLEXC 	:= "01" 
						R06->REDEEXC	:= Space(4)
						R06->DATEXC		:= Space(8)
						R06->PLANEXC	:= Space(20)
						R06->ENDEXC		:= '00'
			 		EndIf
					R06->(MsUnlock())                  
			 		
			 		B7O->(DbSkip())
				EndDo
				
				R06->(DbGoTop())
				RestArea(aAreaBAU)  		
	 		ElseIf l406Valid
	 			R06->(Reclock("R06",.T.))         
			 	R06->IDSUBST    := "N"
				R06->CNPJCPF 	:= Replicate("0",15) 
				R06->DATINI 	:= Space(8)
				R06->MOTEXC 	:= IIf(!Empty(BAU->BAU_EXCEDI),BAU->BAU_EXCEDI,"00")
				R06->NVLEXC   := Iif(Empty(B7O->B7O_NVEXC ),'01', B7O->B7O_NVEXC )
				If B7O->(FieldPos('B7O_DTBLOQ')) > 0
					R06->REDEEXC	:= Iif(Empty(B7O->B7O_REDEXC),Space(4), B7O->B7O_REDEXC)
					R06->PLANEXC	:= Iif(Empty(B7O->B7O_PLAEXC),Space(20),B7O->B7O_PLAEXC) 
					R06->DATEXC		:= dTos(BAU->BAU_DATBLO)
					R06->ENDEXC		:= Iif(Empty(B7O->B7O_ENDEXC),Space(2), B7O->B7O_ENDEXC)
				Else 
					R06->REDEEXC	:= Space(4)
					R06->PLANEXC	:= Space(20)
					R06->ENDEXC		:= Space(2)
					R06->DATEXC		:= Space(8)
				EndIf
				R06->(MsUnlock())   
				
				R06->(DbGoTop())  
				l406Valid := .T.      
	 		EndIf 	
	 	EndIf
	Endif
	
	
	lGera410 := .f.
	if l402Valid .and. BAU->(FieldPos("BAU_OBSGUI")) > 0 .and. !empty(BAU->BAU_OBSGUI)
		lGera410 := .t.
	endIf
	
Return l402Valid


  
//-------------------------------------------------------------------
/*/{Protheus.doc} A400EncEsp
Monta array de especialidades para arquivo A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400EncEsp()
Local nI        
Local nPos      
Local lRet := .F.     
Local cQryGer := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordem										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBF->(DbSetOrder(1))
BAQ->(DbSetOrder(1))
BAX->(DbSetOrder(3))

nI     := 1  
aEspec := {{"00","00"," "," ","","","","","","","","","000"},{"00","00"," "," ","","","","","","","","","000"}}
aTitEsp:= {{.F.,.F.},{.F.,.F.}}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificando se o campo BBF_GERPTU esta preenchido em alguma especialidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BBF->(FieldPos("BBF_GERPTU")) > 0
	cQryGer := "SELECT COUNT(*) QTD FROM "+RetSqlName("BBF")+" WHERE BBF_GERPTU = '1'"
	cQryGer += " AND BBF_CODIGO = '"+TMP->CODIGO+"'"
	cQryGer += " AND D_E_L_E_T_ <> '*'"
	
	cQryGer := ChangeQuery(cQryGer)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQryGer),"CntPTU",.F.,.T.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no BBF							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BBF->(MsSeek(xFilial("BBF")+TMP->CODIGO))

	While (nI <= 2 .And. BBF->BBF_CODIGO == TMP->CODIGO .And. ! BBF->(Eof()))
        
		If (dtos(BBF->BBF_DATBLO) == Space(8)) .Or. (BBF->BBF_DATBLO > dDatGer) .Or. (BBF->BBF_DATBLO >= StoD(cDtBloI) .And. BBF->BBF_DATBLO <= StoD(cDtBloF))
			If BAQ->(MsSeek(xFilial("BAQ")+BBF->(BBF_CODINT+BBF_CDESP)))     
				//Se o campo BBF_GERPTU nao existe ou nao esta configurado, pego as duas primeiras especialidades para a geracao do arquivo
				If BBF->(FieldPos("BBF_GERPTU")) > 0 .And. CntPTU->QTD <> 0
					If BBF->BBF_GERPTU <> "1"
						BBF->(DbSkip())
						Loop
					Endif
				Endif 
				
				lRet := .F.
				
				BAX->(dbSeek(xFilial("BAX")+BBF->(BBF_CODINT+BBF_CDESP+BBF_CODIGO)))
				While BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO) ==;
					 	xFilial("BAX")+BBF->(BBF_CODINT+BBF_CDESP+BBF_CODIGO) .And.;
						!BAX->(Eof())				
				 	If BAX->BAX_GUIMED == '1'	    
				 		lRet := .T.
				 		Exit	
				 	EndIf	
				 	BAX->(dbSkip())					
				EndDo
			                       
				If lRet
					If BBF->(FieldPos("BBF_CODATU")) > 0
						nPos := aScan(aEspec,{|x| x[1] == StrZero(Val(BAQ->BAQ_INTERC),2)+StrZero(Val(BBF->BBF_CODATU),2)})
	                Else
	                	nPos := aScan(aEspec,{|x| x[1] == StrZero(Val(BAQ->BAQ_INTERC),2)+"00"})
	     		Endif
				If  nPos == 0 .AND. A400VETIPPRE()="01"
					If BBF->(FieldPos("BBF_CODATU")) > 0
							aEspec[nI][1] := StrZero(Val(BAQ->BAQ_INTERC),2)
						If !Empty(BBF->BBF_CODATU)
							aEspec[nI][2] := StrZero(Val(BBF->BBF_CODATU),2)
						Else 
                            aEspec[nI][2] := "00"  
                       	Endif
					Else 
						aEspec[nI][1] := StrZero(Val(BAQ->BAQ_INTERC),2)
						aEspec[nI][2] := "00"  
					Endif
                    If BBF->(FieldPos("BBF_GUIESP")) > 0      
	                   	aEspec[nI][3] := IIf(BBF->BBF_GUIESP$'0/ ',IIf(aEspec[nI][1]== "00"," ",'N'),'S')
                    Endif
                       	
                    If BBF->(FieldPos("BBF_GUIATU")) > 0      
	                   	aEspec[nI][4] := If(BBF->BBF_GUIATU$'0/ ',IIf(aEspec[nI][2]== "00"," ",'N'),'S')
                    Endif
                	If BBF->(FieldPos("BBF_NRESP")) > 0      
  							aEspec[nI][5] := Strzero(Val(BBF->BBF_NRESP),Len(BBF->BBF_NRESP))
					Endif	                                 
                	If BBF->(FieldPos("BBF_NRESP2")) > 0      
  							aEspec[nI][6] := Strzero(Val(BBF->BBF_NRESP2),Len(BBF->BBF_NRESP2))
					Endif	      
					If BBF->(FieldPos("BBF_NRATU")) > 0      
	  						aEspec[nI][7] := Strzero(Val(BBF->BBF_NRATU),Len(BBF->BBF_NRATU))
	 				Endif	
                 	If BBF->(FieldPos("BBF_POSGRA")) > 0      
	                 	aEspec[nI][8] := IIF(BBF->BBF_POSGRA$'0/ ',IIf(aEspec[nI][1]=="00"," ",'N'),'S')         
                 	Endif          
                 	If BBF->(FieldPos("BBF_GRADU")) > 0
						cTipGrad := IIf(Empty(BBF->BBF_GRADU),'0',BBF->BBF_GRADU)
						aEspec[nI][9] := cTipGrad
					EndIf  
			       	If BBF->(FieldPos("BBF_PPRCER")) > 0      
	                 	aEspec[nI][10] := IIF(BBF->BBF_PPRCER$'0/ ',IIf(aEspec[nI][1]=="00"," ",'N'),'S')         
                 	Endif  
	        		If BBF->(FieldPos("BBF_NRATU2")) > 0      
		               	aEspec[nI][11] := Strzero(Val(BBF->BBF_NRATU2),Len(BBF->BBF_NRATU2))    
	                Endif	
	        		If BBF->(FieldPos("BBF_GINOBS")) > 0
			 			aEspec[nI][12] := BBF->BBF_GINOBS 
			 		Endif 
	        		If BBF->(FieldPos("BBF_TITATU")) > 0  
	        		    aTitEsp[nI][1] := If(BBF->BBF_TITESP=='1',.T.,.F.) 
		        	    aTitEsp[nI][2] := If(BBF->BBF_TITATU=='1',.T.,.F.)
			   		Else  
					    aTitEsp[nI][1] := If(BBF->BBF_TITESP=='1',.T.,.F.)  
			   		    aTitEsp[nI][2] := .F.
			 		EndIf
				 Else            
					aEspec[nI][1] := " "
					aEspec[nI][2] := " "
					aEspec[nI][3] := " "
					aEspec[nI][4] := " "
					aEspec[nI][5] := STRZERO(0,10)
				Endif  
				If nPos == 0 .AND. A400VETIPPRE()="05"
                	If BBF->(FieldPos("BBF_POSGRA")) > 0      
						aEspec[nI][8] := IIF(BBF->BBF_POSGRA$'0/ ',IIf(aEspec[nI][1]=="00"," ",'N'),'S')         
					EndIf     
				   	If BBF->(FieldPos("BBF_GRADU")) > 0
						cTipGrad := IIf(Empty(BBF->BBF_GRADU),'0',BBF->BBF_GRADU)
						aEspec[nI][9] := cTipGrad
					EndIf  
			       	If BBF->(FieldPos("BBF_PPRCER")) > 0      
	                 	aEspec[nI][10] := IIF(BBF->BBF_PPRCER$'0/ ',IIf(aEspec[nI][1]=="00"," ",'N'),'S')         
                 	Endif        					
				EndIF				
				If BBF->(FieldPos("BBF_CODTIT")) > 0      
					aEspec[nI][13] := IIf(Empty(BBF->BBF_CODTIT),"000",BBF->BBF_CODTIT)
				Endif	      
								
				nI++
				EndIf
			EndIf
		Endif
			
		BBF->(DbSkip())
	EndDo

EndIf
If BBF->(FieldPos("BBF_GERPTU")) > 0
	CntPTU->(dbCloseArea())
EndIf
If nI == 1 .and. A400VeTipPre() = '01'
	l402Valid := .F.
Endif

Return l402Valid



//-------------------------------------------------------------------
/*/{Protheus.doc} A403Inicio
Gera A403
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A403Inicio()

	aGrpSer    := {}
	nQtdGrpSer := 1
	l403Valid  := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta variaveis							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cPresta    := TMP->CODIGO
	cLocAte    := TMP->CODLOC
	cCodInt    := TMP->CODINT
	cTipLoc    := TMP->TIPLOC
	
	//Reposiciona BB8
    If ! BB8->(MsSeek(xFilial("BB8")+cPresta+cCodInt+cLocAte+cTipLoc))
		l403Valid := .F.
	Else

		While (xFilial("BB8")+cPresta+cCodInt+cLocAte+cTipLoc)==(BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT+BB8_CODLOC+BB8_LOCAL)) .and. BB8->(!Eof())
			If ( BB8->BB8_DATBLO >= StoD(cDtBloI) .AND. BB8->BB8_DATBLO <= StoD(cDtBloF) ) .and. !Empty(BB8->BB8_DATBLO)
				BB8->(DbSkip())
			Else
			    Exit
			Endif
		Enddo

		If !(xFilial("BB8")+cPresta+cCodInt+cLocAte+cTipLoc)==(BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT+BB8_CODLOC+BB8_LOCAL)) .OR. BB8->(Eof())
			l403Valid := .F.
		Endif

    Endif

Return l403Valid


//-------------------------------------------------------------------
/*/{Protheus.doc} A400Valid
Valida se vai gerar o registro correspondente no A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400Valid(cReg)
Local lRet

	Do Case 
		Case cReg == "402"
			lRet := A402Inicio()
		Case cReg == "403"
			A403INICIO()
			lRet := ( l402Valid .and. l403Valid )
			R04->(dbSelectArea("R04"))
			R04->(dbSeek(TMP->CODIGO+TMP->CODLOC))
		Case cReg == "404"
			If A400VeTipPre() == "01"
				lRet := ( l402Valid .and. l403Valid )
			Else
				lRet := ( l402Valid .and. l403Valid .and. l404Valid )
			Endif
		Case cReg == "405"
			If A400VeTipPre() == "01"
				lRet := ( l402Valid .and. l403Valid )
			ElseIf A400VeTipPre() == "05"
				lRet := ( l402Valid .and. l403Valid .and. l404Valid )			
			Else
				lRet := ( l402Valid .and. l403Valid .and. l404Valid .and. l405Valid )			
			Endif
		Case cReg == "406" 
		  		lRet := l406Valid
		Case cReg == "407"
				lRet := (l402Valid .And. l407Valid)

		Otherwise
			lRet := .F.
	Endcase

Return lRet

  
//-------------------------------------------------------------------
/*/{Protheus.doc} A400GrpSer 

@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400GrpSer()
	nQtdGrpSer++
Return aGrpSer[nQtdGrpSer-1]


//-------------------------------------------------------------------
/*/{Protheus.doc} A400RANS 
Pega o codigo a ans da operadora do RDA 
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400RANS()         
Local cRet := ""
	
BA0->( DbSetOrder(1) )//BA0_FILIAL+BA0_CODIDE+BA0_CODINT 
BA0->(MsSeek(xFilial("BA0")+cUniOri))	
	
If BA0->(FieldPos("BA0_TPOPED")) > 0 .And. BA0->BA0_TPOPED == "1"
	cRet := "000000"
Else
   	cRet := Alltrim(BA0->BA0_SUSEP)
EndIf
	
Return cRet

  
//-------------------------------------------------------------------
/*/{Protheus.doc} A400Email
Verifica email para geracao do A400
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400Email(cTipo)
Local cRetorno       
Local nSize   := 40   
Default cTipo := ""

If cCodLay >= "A400G"   
	nSize := 80
Endif
	
cRetorno := space(nSize)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Email principal                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "P" .Or. Empty(cTipo)

	If Empty(BB8->BB8_EMAIL) .And. !Empty(BAU->BAU_EMAIL)
		cRetorno := Padr(BAU->BAU_EMAIL,nSize)
	Else                     
		cRetorno := Padr(BB8->BB8_EMAIL,nSize)
	Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Email secundario                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf BB8->(fieldPos("BB8_EMASEC")) > 0 .And. cTipo == "S"
	cRetorno := Padr(BB8->BB8_EMASEC,nSize)
EndIf
                       
If Existblock("P400EMAL")
	cRetorno := ExecBlock("P400EMAL",.F.,.F.,{cRetorno})
Endif
	
Return cRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} A400ObsG
Retorna a observacao da guia

@author TOTVS
@since 11/12/2015
@version P11
/*/
//-------------------------------------------------------------------
function A400ObsG()
local cRetorno := space(250) 

if BAU->(fieldPos("BAU_OBSGUI")) > 0
	cRetorno := padR(allTrim(BAU->BAU_OBSGUI),250)
endIf	

return cRetorno
     
//-------------------------------------------------------------------
/*/{Protheus.doc} A400Web
PTU - A400 - Movimentacao Cadastral de RDA
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400Web()
Local cRetorno 
Local nSize := 50
                     
If cCodLay >= "A400G" 
	nSize := 80
Endif
	
cRetorno := space(nSize)

If Empty(BB8->BB8_WEB) .And. !Empty(BAU->BAU_WEB)
	cRetorno := Padr(BAU->BAU_WEB,nSize)
Else                     
	cRetorno := Padr(BB8->BB8_WEB,nSize)
Endif

Return cRetorno
                       
 
//-------------------------------------------------------------------
/*/{Protheus.doc} A400Fone
PTU - A400 - Movimentacao Cadastral de RDA
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A400Fone(cFone)
Local nTam  
local lNume := .F.
    
    cFone := SubString(alltrim(cFone),1,12)
	nTam  := 1
	
	While nTam <= len(cFone)
		If ! (substr(cFone,nTam,1) $ "0123456789")
			cFone := substr(cFone,1,nTam-1) + substr(cFone,nTam+1,len(cFone)-nTam)
			nTam  := 0  
		Else
			lNume := .T.	
		Endif
		nTam++
	Enddo
	If lNume 
	   cFone := strzero(val(cFone),12)       
	Else 
	   cFone := '000000000000'
	EndIf   

Return cFone           
          
//-------------------------------------------------------------------
/*/{Protheus.doc} A499
PTU - A400 - Movimentacao Cadastral de RDA
@author Equipe PLS
@since 08/06/04 
@version P11
/*/
//-------------------------------------------------------------------
Function A499()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo temporario da Rede Referenciada...                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  Select("R04") > 0
		dbSelectArea("R04") 
	    dbCloseArea() 
    Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo temporario do Grupo de Servicos...                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  Select("R05") > 0 
		dbSelectArea("R05")
	    dbCloseArea() 
	Endif      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo temporario de Exclusao/Substituicao                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  Select("R06") > 0 
		dbSelectArea("R06")
	    dbCloseArea() 
	Endif
Return .F.


//-------------------------------------------------------------------
/*/{Protheus.doc} A400DDD
Verifica se existe o campo DDD caso contrario informa 0000
@author Equipe PLS
@since 24/10/06 
@version P11
/*/
//-------------------------------------------------------------------
Function A400DDD()
Local cRetorno 

	cRetorno := "0000"
	
	If BB8->(FieldPos("BB8_DDD")) > 0
		cRetorno := StrZero(Val(BB8->BB8_DDD),4)
	Endif

Return cRetorno

      
//-------------------------------------------------------------------
/*/{Protheus.doc} CriaSX1
Atualiza perguntas
@author Alex
@since 28/09/05
@version P11
/*/
//-------------------------------------------------------------------
Static Function CriaSX1(cPerg)      

If SX1->(Dbseek(cPerg+'15')) .And. SX1->X1_PERGUNT <> "Layoult	Ptu 450 ?" .or. SX1->(!Dbseek(cPerg+'15'))

		SX1->(DbGoTop())
		If SX1->(Dbseek(cPerg))
			While !Eof() .And. Alltrim(SX1->X1_GRUPO) == Alltrim(cPerg)
				SX1->(RecLock("SX1",.F.))
				SX1->(DbDelete())
				SX1->(MsUnLock())
				SX1->(Dbskip())
			Enddo
		Endif
			
		PutSx1(cPerg,"01","Unimed Origem   		","","","mv_ch1","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par01","","","","","","","","","","","","","","","","", {"Informar a Unimed de Origem"}, {}, {}, "")
		PutSx1(cPerg,"02","Unimed Destino  		","","","mv_ch2","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par02","","","","","","","","","","","","","","","","", {"Informar a Unimed de Destino"}, {}, {}, "")
		PutSx1(cPerg,"03","RDA Inicial			","","","mv_ch3","C",06,0,0,"G","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),"","","mv_par03","","","","","","","","","","","","","","","","", {"Informar a RDA Inicial"}, {}, {}, "")
		PutSx1(cPerg,"04"," RDA Final			","","","mv_ch4","C",06,0,0,"G","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),"","","mv_par04","","","","","","","","","","","","","","","","", {"Informar a RDA Final"}, {}, {}, "")
		PutSx1(cPerg,"05","Dt.Bloq. Inicial		","","","mv_ch5","D",08,0,0,"G","",	""										,"","","mv_par05","","","","","","","","","","","","","","","","", {"Informar a dat de bloqueio Inicial"}, {}, {}, "")
		PutSx1(cPerg,"06","Dt.Bloq. Final		","","","mv_ch6","D",08,0,0,"G","",""										,"","","mv_par06","","","","","","","","","","","","","","","","", {"Informar a dat de bloqueio Final"}, {}, {}, "")
		PutSx1(cPerg,"07","Diretorio de Gravaçõa","","","mv_ch7","C",50,0,0,"G","",""										,"","","mv_par07","","","","","","","","","","","","","","","","", {"Informar o diretório aonde será gravado o arquivo"}, {}, {}, "")
		PutSx1(cPerg,"08","Ver Log da Geraçõa	","","","mv_ch8","N",01,0,0,"C","",	""										,"","","mv_par08","Sim","","","","Não","","","","","","","","","","","", {"Exibe o arquivo de log em tela"}, {}, {}, "")
		PutSx1(cPerg,"09","Tipos de Prestadores	","","","mv_ch9","C",24,0,0,"G","","BY0PLS"								,"","","mv_par09","","","","","","","","","","","","","","","","", {"Informar os tipos de prestadores "}, {}, {}, "")
		PutSx1(cPerg,"10","Imp. RDA s/ GuiMed	","","","mv_cha","N",01,0,0,"C","",""										,"","","mv_par10","Sim","","","","Não","","","","","","","","","","","", {"Gera informações sem Guia Médico"}, {}, {}, "")
		PutSx1(cPerg,"11","Imp. RDA Bloqueada	","","","mv_chb","N",01,0,0,"C","",""										,"","","mv_par11","Sim","","","","Não","","","","","","","","","","","", {"Gera informações das RDA Bloqueadas"}, {}, {}, "")
		PutSx1(cPerg,"12","Layoult				","","","mv_chc","C",06,0,0,"C","",""										,"","","mv_par12","","","","","","","","","","","","","","","","", {"Informar o Layout para a geraçõa do arquivo"}, {}, {}, "")
		PutSx1(cPerg,"13","Imprime Impostos		","","","mv_chd","N",01,0,0,"C","",""										,"","","mv_par13","Sim","","","","Não","","","","","","","","","","","", {"Imprime impostos"}, {}, {}, "")
		PutSx1(cPerg,"14","Gera Arquivo Ptu450	 ?        ","","","mv_che","N",01,0,0,"C","",""										,"","","mv_par14","Sim","","","","Não","","","","","","","","","","","", {"Gera o arquivo do Ptu 450"}, {}, {}, "")
		PutSx1(cPerg,"15","Layoult	Ptu 450 ?","","","mv_chf","C",06,0,0,"C","",""										,"","","mv_par15","","","","","","","","","","","","","","","","", {"Informar o Layout para a geraçõa do arquivo"}, {}, {}, "")
	
EndIf  

		
Return
        
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSLSC400
F3 da listagem das criticas do ptu 400  
@author Daher
@since 01/06/05
@version P11
/*/
//-------------------------------------------------------------------
Function PLSLSC400(cDado1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL aData
LOCAL cSQL
LOCAL aLista    := {}
LOCAL nInd                     
LOCAL nPos                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ coloca virgula no comeco (caso tenha inicializador padrao)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDado1  := AllTrim(cDado1)

if subs(cDado1,len(cDado1),1) != "," .AND. cDado1 != ""
	cDado1 += ","
endif

aData := {}
aadd(aData,{"01","Médico"})
aadd(aData,{"02","Hospital"})
aadd(aData,{"03","Laboratório"})
aadd(aData,{"04","Clínica"})
aadd(aData,{"05","Pessoa Física - Não médico"})
aadd(aData,{"06","Centro de Diagnósticos"})
aadd(aData,{"07","Parceiro Comercial"})
aadd(aData,{"08","Home Care (atendimentos domiciliares)"})
AADD(aData,{"10","Hospital Dia"})
AADD(aData,{"11","Pronto Atendimento"})
AADD(aData,{"12","Pronto Socorro"})

For nInd := 1 To Len(aData)
		aadd(aLista,{aData[nInd,1],aData[nInd,2],If(aData[nInd,1]$cDado1,.T.,.F.)})
Next

   DEFINE MSDIALOG oDlg TITLE "Tipos de Prestadores" FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()

   @ 020,012 SAY oSay PROMPT "Selecione o(s) tipo(s) de prestador(es) que deve(m) ser enviados" SIZE 300,010 OF oDlg PIXEL COLOR CLR_HBLUE

   oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
   oCritica:AddColumn(TcColumn():New(" ",{ || IF(aLista[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
            "@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

   oCritica:AddColumn(TcColumn():New("Código",{ || OemToAnsi(aLista[oCritica:nAt,1]) },;
            "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     

   oCritica:AddColumn(TcColumn():New("Descrição",{ || OemToAnsi(aLista[oCritica:nAt,2]) },;
            "@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     

   oCritica:SetArray(aLista)         
   oCritica:bLDblClick := { || aLista[oCritica:nAt,3] := IF(aLista[oCritica:nAt,3],.F.,.T.) }

   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})


If nOpca == K_OK
                  
   cDado1 := ""
   For nInd := 1 To Len(aLista)
   
       If aLista[nInd,3]
			If nInd <= 20
             cDado1 += aLista[nInd,1]+","
          Endif   
          
          nPos := Ascan(aData,{|x| x[1] == aLista[nInd,1]})

       Endif   
   Next
Endif
                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cDado1,len(cDado1),1) == ","
	cDado1 := subs(cDado1,1,len(cDado1)-1)
endif                
    
    
Return
      
       
//-------------------------------------------------------------------
/*/{Protheus.doc} PLS400VLDA
Gera log de critica para campo obrigatorio nao preenchido
@author Equipe PLS
@since 02/02/11
@version P11
/*/
//-------------------------------------------------------------------
Function PLS400VLDA(cRegistro)
Local cRet := ""

Do Case
    Case cRegistro == "NM_DIR_TEC"
        If BAU->BAU_TIPPE == "J" .And. Empty(cNomDir)
            Aadd(aCriticas, {"ATENCAO - RDA "+BAU->BAU_CODIGO+" -> Prestador sem Nome do Diretor Tecnico de Saude",""} )
            cRet := Space(70)
        Else
            cRet := cNomDir 
        EndIf
        
    
    Case cRegistro == "SG_CONS_DI" 
        If BAU->BAU_TIPPE == "J" .And. Empty(cSgCDir)  
            Aadd(aCriticas, {"ATENCAO - RDA "+BAU->BAU_CODIGO+" -> Informe a Sigla do Conselho Profissional do diretor tecnico da entidade de saude.",""} )
            cRet := Space(12)
        Else
            cRet := cSgCDir 
        EndIf
        
    Case cRegistro == "CD_CONS_DI" 
        If BAU->BAU_TIPPE == "J" .And. Empty(cCrmDir)  
            Aadd(aCriticas, {"ATENCAO - RDA "+BAU->BAU_CODIGO+" -> Informe o Numero do Conselho do diretor tecnico da entidade de saude.",""} )
            cRet := Space(15)
        Else
            cRet := cCrmDir 
        EndIf  
        
    Case cRegistro == "SG_UF_CONS" 
        If BAU->BAU_TIPPE == "J" .And. Empty(cUFCDir)  
            Aadd(aCriticas, {"ATENCAO - RDA "+BAU->BAU_CODIGO+" -> Informe a Sigla da Unidade Federativa do Conselho do diretor tecnico da entidade de saude.",""} )
            cRet := Space(2)
        Else
            cRet := cUFCDir 
        EndIf        
    
EndCase
        
Return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} Gera450Ptu
Gera o arquivo texto do ptu 450
@author Equipe PLS
@since 20/09/11
@version P11
/*/
//-------------------------------------------------------------------
Static Function Gera450Ptu()
Local cQuery:=""

PTULn("R451",.T.,.F.)     // zerando o contador de linha

If Select("TMP") > 0
	TMP->(dbCloseArea())
Endif
                   
If Select("TMP1") > 0
	TMP1->(dbCloseArea())                                                    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query							  				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT BAU.BAU_CODIGO CODIGO,B0G.B0G_ABRRED,B0G.B0G_CODREF,B0G.B0G_DESCRI AS DESCRI,BB8.BB8_CODLOC "
cQuery += "FROM " 	+ cBAUname + " BAU, "	
cQuery += 		  	+ cBAWname + " BAW, "
cQuery += 			+ cBB8name + " BB8,  "
cQuery += 			+ cB0GName + " B0G  "
cQuery += "WHERE BAU.BAU_FILIAL = '" + xFilial("BAU") + "' "
cQuery += "  AND BAU.BAU_TIPPRE <> '" + cTipOpe + "' "
cQuery += "  AND BAU.BAU_CODIGO >= '" + cRdaIni + "' "
cQuery += "  AND BAU.BAU_CODIGO <= '" + cRdaFim + "' "
cQuery += "  AND (BAU.BAU_DATBLO = '        '" 
If lImpBloq
	cQuery += " OR BAU.BAU_DATBLO  BetWeen '"+ cDtBloI +"' AND '"+ cDtBloF + "'"
EndIf
cQuery += ") AND BAU.D_E_L_E_T_ <> '*' "
cQuery += "  AND BAW.BAW_CODIGO = BAU.BAU_CODIGO "
cQuery += "  AND BAW.BAW_FILIAL = '" + xFilial("BAW") + "' "
cQuery += "  AND BAW.BAW_CODINT = '" + cUniOri + "' "
cQuery += "  AND BAW.D_E_L_E_T_ <> '*' "
cQuery += "  AND BB8.BB8_FILIAL = '" + xFilial("BB8") + "' "
cQuery += "  AND BB8.BB8_CODIGO = BAU.BAU_CODIGO "
cQuery += "  AND BB8.BB8_GUIMED <> '0' "
cQuery += "  AND (BB8.BB8_DATBLO = ' ' "
If lImpBloq
	cQuery += " OR BB8.BB8_DATBLO  BetWeen '"+ cDtBloI +"' AND '"+ cDtBloF + "'"
EndIf
cQuery += ") AND BB8.D_E_L_E_T_ <> '*' "
cQuery += "  AND B0G.B0G_FILIAL = '" + xFilial("B0G") + "' "
cQuery += "  AND B0G.B0G_CODRDA = BAU.BAU_CODIGO "
cQuery += "  AND B0G.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY BAU.BAU_CODIGO "
PLSQuery(cQuery,If(BI3->(FieldPos("BI3_REDEDI"))>0,"TMP1","TMP"))

If BI3->(FieldPos("BI3_REDEDI")) > 0           
	If TMP1->(!Eof())     
		DBSelectArea("TMP1")
		DbGotop()         
		Cria450Arq()    
	Endif	
Else

	MsgStop("Rodar o compatibilizador UPDPLS0C para gerar o PTU A450","Atenção")
Endif	
     

If Select("TMP") > 0
	TMP->(dbCloseArea())
Endif
                   
If Select("TMP1") > 0
	TMP1->(dbCloseArea())                                                    
Endif

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} AcumulaA109

@author Equipe PLS
@since 09/20/11
@version P11
/*/
//-------------------------------------------------------------------
Function AcumulaA459(cLayOut)

NTOTR452 ++


Return NTOTR452      


//-------------------------------------------------------------------
/*/{Protheus.doc} Cria450Arq
Cria arquivo A450
@author Equipe PLS
@since 09/20/11
@version P11
/*/
//-------------------------------------------------------------------
Static Function Cria450Arq()

Local aStru452		:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis R53 e R454						                       		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCodGruSer := ""
Local nCont      := 0
Local aStru453   := {}
Local aStru454   := {}   
Local aRdaInc    := {}
Local aRdaExc    := {}

Private cAliasTrb	:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura R452								                       		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru452,{"B0G_ABRRED","C",(TamSx3("B0G_ABRRED")[1]),(TamSx3("B0G_ABRRED")[2])})
AADD(aStru452,{"B0G_CODREF","C",(TamSx3("B0G_ABRRED")[1]),(TamSx3("B0G_CODREF")[2])})
AADD(aStru452,{"DESCRI", "C",(TamSx3("BI3_DESCRI")[1]),(TamSx3("BI3_DESCRI")[2])})
AADD(aStru452,{"IDREG","C",1,0})                                                 
AADD(aStru452,{"RPLANS","C",(TamSx3("BI3_SUSEP")[1]),(TamSx3("BI3_SUSEP")[2])})
AADD(aStru452,{"CLAPLS","C",(TamSx3("BI3_CLAPLS")[1]),(TamSx3("BI3_CLAPLS")[2])})
AADD(aStru452,{"SITANS","C",(TamSx3("BI3_SITANS")[1]),(TamSx3("BI3_SITANS")[2])})
AADD(aStru452,{"CODSEG","C",(TamSx3("BI3_CODSEG")[1]),(TamSx3("BI3_CODSEG")[2])})   
AADD(aStru452,{"CODACO","C",1,0})  
AADD(aStru452,{"ABRANG","C",1,0})  
AADD(aStru452,{"CHAVE" ,"C",11,0}) 

If cCodLay >= "A400G"                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura R53								                       		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	AADD(aStru453,{"CHAVE"    ,"C",15,0})  
	AADD(aStru453,{"REDEATEND","C",04,0})  
	AADD(aStru453,{"NMPRODUTO","C",60,0})  
	AADD(aStru453,{"REGPLANO" ,"C",20,0})  
	AADD(aStru453,{"IDEXCECAO","C",01,0})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura R54								                       		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
	AADD(aStru454,{"CHAVE"    ,"C",15,0})  
	AADD(aStru454,{"CDUNIPRE" ,"C",04,0})  
	AADD(aStru454,{"CDCNPJCPF","C",15,0})  
	AADD(aStru454,{"CDGRSERV" ,"C",03,0})  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria areas de trabalho						                       		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq	 := CriaTrab( aStru452, .T. )
DbUseArea(.T.,,cNomArq,"TMP",.T.)
TMP->(DbCreateInd(cNomArq, "B0G_CODREF+DESCRI",{|| B0G_CODREF+DESCRI }))
DbSelectArea("TMP")
DbSetOrder(1)

If cCodLay >= "A400G"  
	B3Z->(DbSetOrder(1))//B3Z_FILIAL+B3Z_CODIGO+B3Z_VERSAO+B3Z_CODRDA
	BAU->(DbSetOrder(1))//BAU_FILIAL+BAU_CODIGO
	
	cNomArq	 := CriaTrab( aStru453, .T. )
	DbUseArea(.T.,,cNomArq,"R53",.T.)
	R53->(DbCreateInd(cNomArq, "CHAVE",{|| CHAVE }))
	DbSelectArea("R53")
	DbSetOrder(1)	
	
	cNomArq	 := CriaTrab( aStru454, .T. )
	DbUseArea(.T.,,cNomArq,"R54",.T.)
	R54->(DbCreateInd(cNomArq, "CHAVE",{|| CHAVE }))
	DbSelectArea("R54")
	DbSetOrder(1)
EndIf

BeginSql Alias cAliasTrb    
    
	SELECT * FROM %table:BI3% BI3
	WHERE BI3.BI3_GUIMED<>'0' AND BI3_REDEDI<>%exp:Space(TamSx3("BI3_REDEDI")[1])% AND BI3.%notDel%
Endsql	

BI6->(dbSetOrder(1))//BI6_FILIAL + BI6_CODSEG	  
BF7->(dbSetOrder(1))//BF7_FILIAL + BF7_CODORI                            
BI4->(dbSetOrder(1))//BI4_FILIAL + BI4_CODACO
BIN->(dBSetOrder(1))//BIN_FILIAL + BIN_CODIGO + BIN_CODINT + BIN_CODLOC + BIN_CODGRU

If (cAliasTrb)->(!Eof())
	While (cAliasTrb)->(!Eof())
	    If TMP->(!Dbseek(TMP1->B0G_CODREF+(cAliasTrb)->BI3_DESCRI))
			TMP->(Reclock("TMP",.T.))         
			TMP->B0G_ABRRED:=Substr((cAliasTrb)->BI3_REDEDI,1,2)
			TMP->B0G_CODREF:=Substr((cAliasTrb)->BI3_REDEDI,3,2)
			TMP->DESCRI:=(cAliasTrb)->BI3_DESCRI
			TMP->IDREG:=If(Empty((cAliasTrb)->BI3_SCPA),"1","2")
			
			If TMP->IDREG == "1"
				TMP->RPLANS:=(cAliasTrb)->BI3_SUSEP  
			Else
				TMP->RPLANS:=(cAliasTrb)->BI3_SCPA
			EndIf                                                         
			
			TMP->CLAPLS:=(cAliasTrb)->BI3_CLAPLS
			TMP->SITANS:=IIF(!Empty((cAliasTrb)->BI3_SITANS),(cAliasTrb)->BI3_SITANS,"0")				
			aArea := TMP->(GetArea())
				
			BI6->(DbSeek(xFilial("BI6")+(cAliasTrb)->BI3_CODSEG))
			TMP->CODSEG:= IIF(!Empty(BI6->BI6_SEGPTU),StrZero(Val(BI6->BI6_SEGPTU),2),"00")
			
			BF7->(DbSeek(xFilial("BF7")+(cAliasTrb)->BI3_ABRANG))
			TMP->ABRANG:= IIF(!Empty(BF7->BF7_CODEDI),BF7->BF7_CODEDI,"0")
			
			BI4->(DbSeek(xFilial("BI4")+(cAliasTrb)->BI3_CODACO))
			If BI4->BI4_CODEDI ==  "1" //Apartamento(Individual)
		   		TMP->CODACO := "B"
			ElseIf BI4->BI4_CODEDI ==  "2" //Enfermaria(Coletivo)
		   		TMP->CODACO := "A"
		   	ElseIf BI4->BI4_CODEDI ==  "4" //Ambulatorial
		   		TMP->CODACO := "C"
		   	EndIf
		   	
		   	TMP->CHAVE := (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO		
			RestArea(aArea)
						
		  	TMP->(MsUnlock())                  
		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se gera registros R453 e R454		                       		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	If cCodLay >= "A400G" .And. B3Z->(DbSeek(xFilial("B3Z")+(cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO))
		  		cCodGruSer := "000"
		  		aRdaInc    := {}
		  		aRdaExc    := {}  
		  				  		
		  		While (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO == B3Z->(B3Z_CODIGO+B3Z_VERSAO) .And. !B3Z->(Eof())
		   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Adiciona Rdas para array de controle  		                       		 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		  			If BAU->(DbSeek(xFilial("BAU")+B3Z->B3Z_CODRDA)) .And. !Empty(BAU->BAU_CPFCGC) 
		  				
		  				If cCodLay >= "A400I"
		  					cCodGruSer := B3Z->B3Z_CDGRSR
		  				Else
			  				If BIN->(MsSeek(xFilial("BIN")+BAU->BAU_CODIGO+(cAliasTrb)->BI3_CODINT))
								While (xFilial("BIN")+BAU->BAU_CODIGO+(cAliasTrb)->BI3_CODINT)==(BIN->BIN_FILIAL+BIN->BIN_CODIGO+BIN->BIN_CODINT) .and. BIN->(!Eof())
									If BB8->(DbSeek(BIN->BIN_FILIAL+BIN->BIN_CODIGO+BIN->BIN_CODINT+BIN->BIN_CODLOC))
										If BB8->(BB8_GUIMED) <> "0"
										    cCodGruSer := BIN->BIN_CODGRU
							   				Exit
								   		Endif	
							   		Endif	
								   BIN->(DBSKIP())
								Enddo
							Endif  
						
						Endif  
						   
						If B3Z->B3Z_INDEXC == '1' //Inclusao
							Aadd(aRdaInc,{Strzero(Val(BAU->BAU_CPFCGC),15),cCodGruSer})  
		  				ElseIf B3Z->B3Z_INDEXC == '2' //Exclusao
		  					Aadd(aRdaExc,{Strzero(Val(BAU->BAU_CPFCGC),15),cCodGruSer}) 
		  				EndIf	
		  				
		            EndIf
		            
		  			B3Z->(DbSkip())
		  		EndDo 
		  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera R453 de inclusao               		                       		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		  		If len(aRdaInc) > 0  
			  		R53->(Reclock("R53",.T.))     
			  		R53->REDEATEND := Substr((cAliasTrb)->BI3_REDEDI,1,4)
					R53->NMPRODUTO := Padr((cAliasTrb)->BI3_DESCRI,60)  
					If TMP->IDREG == "1"
						R53->REGPLANO := (cAliasTrb)->BI3_SUSEP  
					Else
						R53->REGPLANO := (cAliasTrb)->BI3_SCPA
					EndIf  
				    
					R53->IDEXCECAO := "1"
			  		R53->CHAVE := (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO + "4531"
			  		R53->(MsUnlock()) 
			  	EndIf	 
  				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera R454 de inclusao               		                       		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			  	For nCont := 1 to len(aRdaInc)  
			  		R54->(Reclock("R54",.T.))     
			  		R54->CDUNIPRE  := PlsIntPad()
					R54->CDCNPJCPF := aRdaInc[nCont,1] 
					R54->CDGRSERV  := aRdaInc[nCont,2]
			  		R54->CHAVE := (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO  + "4541"
			  		R54->(MsUnlock()) 
			  	Next
			  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera R453 de exclusao               	                      	    	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		  		If len(aRdaExc) > 0  
			  		R53->(Reclock("R53",.T.))     
			  		R53->REDEATEND := Substr((cAliasTrb)->BI3_REDEDI,1,4)
					R53->NMPRODUTO := Padr((cAliasTrb)->BI3_DESCRI,60)  
					If TMP->IDREG == "1"
						R53->REGPLANO := (cAliasTrb)->BI3_SUSEP  
					Else
						R53->REGPLANO := (cAliasTrb)->BI3_SCPA
					EndIf  
				    
					R53->IDEXCECAO := "2"
			  		R53->CHAVE := (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO + "4532"
			  		R53->(MsUnlock()) 
			  	EndIf	  
			  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera R454 de exclusao              		                         		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			  	For nCont := 1 to len(aRdaExc)  
			  		R54->(Reclock("R54",.T.))     
			  		R54->CDUNIPRE  := PlsIntPad()
					R54->CDCNPJCPF := aRdaExc[nCont,1] 
					R54->CDGRSERV  := aRdaExc[nCont,2]
			  		R54->CHAVE := (cAliasTrb)->BI3_CODINT+(cAliasTrb)->BI3_CODIGO+(cAliasTrb)->BI3_VERSAO + "4542"
			  		R54->(MsUnlock()) 
			  	Next   
		  	EndIf                
		Endif  	
 	 	(cAliasTrb)->(DbSkip())           
  	Enddo      
Else
	MsgStop("PTU A450 Não Gerado devido o campo BI3_REDEDI não estar preenchido","Atenção")
Endif

(cAliasTrb)->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no topo dos arquivos temporarios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP->(DbGoTop())
If cCodLay >= "A400G"  
	R53->(DbGoTop())
	R54->(DbGoTop())
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para manipulação do arq tmp³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLU400TMP")
	Execblock("PLU400TMP",.F.,.F.,{})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o arquivo A450                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP->(DbGoTop())
If TMP->(!Eof())                    
	PlsPTU(mv_par15,cNomArq2,cDirNov)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivos temporarios                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP1->(DbCloseArea())
TMP->(DbCloseArea())
If cCodLay >= "A400G"  
	R53->(DbCloseArea())
	R54->(DbCloseArea())
EndIf

Return              


//-------------------------------------------------------------------
/*/{Protheus.doc} Gera408 
Verifica se vai gerar o tipo 408  
@author Equipe PLS
@since 02/29/12
@version P11
/*/
//-------------------------------------------------------------------
Function Gera408(n)                                                                                       

Local cTpPre    := ""                                                      
Local cTipPress := "" 
Local nRec05	:=R05->(RECNO())
Local nContR05	:=0

If cCodLay >= "A400D"
	cTpPre := "02|03|04|06|08|10|11|12"   
Else
	cTpPre := "02|03|04|06|08|10|11"   
EndIf

If 	cCodLay >= "A400E"
	cTipPress:= IIf(A400VETIPPRE()$cTpPre ,IIF(BB8->BB8_PRTACD=='1','S','N'),'N')
Else
	cTipPress:= IIf(A400VETIPPRE()$cTpPre ,IIF(BAU->BAU_PRTACD=='S','S','N'),'N')
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Versoes anteriores busca o nivel de acreditacao no prestador    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If n == 2 .And. cCodLay < "A400E" 

	nBB8Tot	:=0
	nImpBB8	:=0

	R05->(DbGotop())

	while R05->(!Eof())
	   nContR05++     
	   R05->(DbSkip())
	Enddo
	R05->(DbGoTo(nRec05))
	
	If nContR05 == nRec05
	
		If cTipPress == "S"
			lGera408 := .T.
	 
			BB8->(DbSetOrder(1))
			If BB8->(DbSeek(xFilial("BB8")+BAU->BAU_CODIGO))
			   While !Eof() .and. BB8->BB8_CODIGO == BAU->BAU_CODIGO 
			        If BB8->BB8_GUIMED == "1"  .AND. Empty(BB8->BB8_DATBLO)
						nTotal408++   
						R08->(Reclock("R08",.T.))         
						R08->CGC  	:= Strzero(Val(If(!Empty(BB8->BB8_CPFCGC),BB8->BB8_CPFCGC,BAU->BAU_CPFCGC)),15)
						R08->ACREDI	:= IIf(A400VETIPPRE()$cTpPre ,IIF(BAU->BAU_PRTACD=='S',BAU->BAU_INSACR,''),'')
						R08->NIVEL	:= IIf(A400VETIPPRE()$cTpPre ,IIF(BAU->BAU_PRTACD=='S',IIF(Len(ALLTRIM(BAU->BAU_NIVACR))>0,BAU->BAU_NIVACR,'4'),'4'),'4')
				  		R08->(MsUnlock())                  
				  	Endif	
				   BB8->(DbSkip())
			   Enddo
			   R08->(DbGotop())
			Endif
		Else
			lGera408 := .F.
		Endif       
	Else
		lGera408 := .F.		
	Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Versao 6.2 busca o nivel de acreditacao no local de atendimento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cCodLay >= "A400E" 

   	If BB8->BB8_GUIMED == "1"  .AND. cTipPress == "S"
		lGera408 := .t.
		nTotal408++   
		R08->(Reclock("R08",.T.))         
		R08->CGC  	:= Strzero(Val(If(!Empty(BB8->BB8_CPFCGC),BB8->BB8_CPFCGC,BAU->BAU_CPFCGC)),15)
		R08->ACREDI	:= IIf(A400VETIPPRE()$cTpPre ,IIF(BB8->BB8_PRTACD=='1',BB8->BB8_INSACR,''),'')
		R08->NIVEL	:= IIf(A400VETIPPRE()$cTpPre ,IIF(BB8->BB8_PRTACD=='1',IIF(Len(ALLTRIM(BB8->BB8_NIVACR))>0,BB8->BB8_NIVACR,'4'),'4'),'4')
		R08->REFEND	:= SUBSTR(BB8->BB8_CODLOC,2,2)
		R08->(MsUnlock())                  
					
		R08->(DbGotop())
	else
		lGera408 := .f.
	EndIf
Endif


Return(cTipPress)                  
                                     
  
//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSXB
Ajusta no grupo consulta padrao. 
@author Equipe PLS
@since 22/07/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function AjustaSXB()

SXB->(DbSetOrder(1))
If !SXB->(MsSeek("BY0PLS"+"1"+"01"))
	SXB->(RecLock("SXB",.T.)) 
	SXB->XB_ALIAS   := "BY0PLS"  
	SXB->XB_TIPO    := "1"
	SXB->XB_SEQ     := "01"	
	SXB->XB_COLUNA  := "RE"  
	SXB->XB_DESCRI  := "Tipo de Prestador"
	SXB->XB_DESCSPA := "Tipo de Prestador" 
	SXB->XB_DESCENG := "Provider type"
	SXB->XB_CONTEM  := "SX5"  
	SXB->(MsUnlock())
EndIf

If !SXB->(MsSeek("BY0PLS"+"2"+"01"))
	SXB->(RecLock("SXB",.T.)) 
	SXB->XB_ALIAS   := "BY0PLS"  
	SXB->XB_TIPO    := "2"
	SXB->XB_SEQ     := "01"	
	SXB->XB_COLUNA  := "01"  
	SXB->XB_DESCRI  := ""
	SXB->XB_DESCSPA := "" 
	SXB->XB_DESCENG := ""
	SXB->XB_CONTEM  := "PLSLSC400(@mv_par09)"  
	SXB->(MsUnlock())
EndIf 

If !SXB->(MsSeek("BY0PLS"+"5"+"01"))
	SXB->(RecLock("SXB",.T.)) 
	SXB->XB_ALIAS   := "BY0PLS"  
	SXB->XB_TIPO    := "5"
	SXB->XB_SEQ     := "01"	
	SXB->XB_COLUNA  := ""  
	SXB->XB_DESCRI  := ""
	SXB->XB_DESCSPA := "" 
	SXB->XB_DESCENG := ""
	SXB->XB_CONTEM  := '"xx"'
	SXB->(MsUnlock())
EndIf

Return       

  
//-------------------------------------------------------------------
/*/{Protheus.doc} PTU400MEC
Verifica se ha indicador de residencia em saude reconhecida pelo MEC
@author Equipe PLS
@since 28/08/13
@version P11
/*/
//-------------------------------------------------------------------
Function PTU400MEC(cInd)    
Local cSql := ""
Local cRet := "N"     
Default cInd := ""

If A400VeTipPre() ==  "01"
	cSql := " SELECT COUNT(BLJ_FILIAL) AS CONT FROM "+RetSqlName("BLJ")
	cSql += " WHERE BLJ_FILIAL = '"+xFilial("BLJ")+"' "
	cSql += " AND BLJ_CODIGO = '"+BAU->BAU_CODIGO+"' "
	cSql += " AND BLJ_TIPO = '0' "
	cSql += " AND BLJ_RECMEC = '1' "
	
	If cCodLay >= "A400G" .And. !Empty(cInd) .And. BLJ->(FieldPos('BLJ_INDEDI')) > 0
		cSql += " AND BLJ_INDEDI = '"+cInd+"' "   
	EndIf
	cSql += " AND D_E_L_E_T_ <> '*' "   
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"BLJTEMP",.F.,.T.)
		
	If !BLJTEMP->(Eof()) .And. BLJTEMP->CONT > 0
		cRet := "S"
	EndIf		
	
	If cCodLay >= "A400G" .And. !Empty(cInd) .And. ;
		(cInd == "1" .And. aEspec[1][1] == "00" .Or. ;
		 cInd == "2" .And. aEspec[2][1] == "00" .Or. ;
		 cInd == "3" .And. aEspec[1][2] == "00" .Or. ;
		 cInd == "4" .And. aEspec[2][2] == "00") 
		
		cRet := Space(1)
		
	EndIf
	
	BLJTEMP->(DbCloseArea())

ElseIf cCodLay >= "A400G"
	cRet := Space(1)
EndIf	

Return(cRet)     
      
 
//-------------------------------------------------------------------
/*/{Protheus.doc} PTUA400CBO
Verifica se o CBOS do prestador de saude  
@author Equipe PLS
@since 19/09/13
@version P11
/*/
//-------------------------------------------------------------------
Function PTUA400CBO()
Local cCBOS    := "000000"    
Local aAreaBAQ := BAQ->(GetArea()) 
Local aAreaBAX := BAX->(GetArea())

If A400VeTipPre() $  "01/05" 
    BAQ->(DbSetOrder(1))//BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP
	BAX->(DbSetOrder(1))//BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
	If BAX->(DbSeek(xFilial("BAX")+BAU->BAU_CODIGO)) 
		While xFilial("BAX")+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODIGO) .And. !BAX->(Eof())
			If Empty(BAU->BAU_DATBLO)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Prestador nao bloqueado devo considerar vigencia na BAX            		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BAX->BAX_ESPPRI == "1" .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) .And. (Empty(BAX->BAX_VIGDE) .Or. dDataBase >= BAX->BAX_VIGDE)
					If BAQ->(DbSeek(xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP))) .And. !Empty(BAQ->BAQ_CBOS)
				    	cCBOS := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6)
				    	Exit
				    EndIf			
				EndIf  
			Else 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Prestador bloqueado nao considero vigencia na BAX                  		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BAX->BAX_ESPPRI == "1"
					If BAQ->(DbSeek(xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP))) .And. !Empty(BAQ->BAQ_CBOS)
				    	cCBOS := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6)
				    	Exit
				    EndIf			
				EndIf  
			EndIf	
			BAX->(DbSkip())
		EndDo
	EndIf 
	
	If cCBOS == "000000" .And. !Empty(BAU->BAU_CBO)                    
		cCBOS := Substr(PLSDELIM(BAU->BAU_CBO),1,6)
	EndIf
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para tratar CBOS                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL400CBO")
	cCBOS := ExecBlock("PL400CBO",.F.,.F.,{cCBOS,BAU->BAU_CODIGO,BAQ->(Recno())})
    cCBOS := Substr(PLSDELIM(cCBOS),1,6)
EndIf 
   
RestArea(aAreaBAQ) 
RestArea(aAreaBAX)

Return(cCBOS)

//-------------------------------------------------------------------
/*/{Protheus.doc} PTUA400SEX
Verifica se o sexo do profissional e exibe critica   
@author Equipe PLS
@since 19/09/13
@version P11
/*/
//-------------------------------------------------------------------
Function PTUA400SEX()
Local cRet := Space(1)

If A400VETIPPRE()$ "01|05"
	If BAU->BAU_SEXO == "0"
		cRet := "M"
    ElseIf  BAU->BAU_SEXO == "1" 
    	cRet := "F"
    Else
		AADD(aCriticas, {"Profissional pessoa física sem Sexo informado - RDA: " + BAU->BAU_CODIGO,""} )
	EndIf	
EndIf

Return(cRet)	


//-------------------------------------------------------------------
/*/{Protheus.doc} PTUA400GIN
Verifica se o profissional atende ginecologia/obstetricia
@author Equipe PLS
@since 19/09/13
@version P11
/*/
//-------------------------------------------------------------------
Function PTUA400GIN()
Local cRet := "0"
Local nI   := 0

For nI := 1 to len(aEspec)
	If aEspec[nI][01] == "60"
		If !Empty(aEspec[nI][12])
			cRet := aEspec[nI][12]
		Else
			AADD(aCriticas, {"Informe se o profissional atende Ginec/Obstr (BBF_GINOBS) - RDA: " + BAU->BAU_CODIGO,""} )	
	    EndIf
	EndIf	
Next 
			 			
Return cRet	

 
//-------------------------------------------------------------------
/*/{Protheus.doc} PTUA400CNE
Retorna CNES da RDA ja tratado 
@author Equipe PLS
@since 19/09/13
@version P11
/*/
//-------------------------------------------------------------------
Function PTUA400CNE()
Local cRet := ""
Local lOnlyNumb := .T.
Local nCont := 0

cRet := Alltrim(BB8->BB8_CNES) 
If !Empty(cRet)
	For nCont := 1 to len(cRet)
		If !Substr(cRet,nCont,1) $ "0123456789"
			lOnlyNumb := .F.
			Exit
		EndIf
	Next
	If lOnlyNumb
		cRet := Strzero(Val(cRet),7)
	Else
		cRet := Padr(cRet,7)	
	EndIf
Else
	cRet := "9999999"
EndIf	

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} P400SUBS
Retorna Se Existe RDA EXCLUSÃO / SUBSTITUIÇÃO
@author Equipe PLS
@since 21/06/15
@version P11
/*/
//-------------------------------------------------------------------
Function P400SUBS()
Local cSubs,cCNPJCPF := ""
Local cRDASUB  	:= Alltrim(BAU->BAU_RDASUB)
Local cDtIni   := dTos(BAU->BAU_DATBLO+1)
//Local aAreaBAU 	:= BAU->(GetArea())
Local nRecnoBAU := BAU->(Recno())
Local cMotExcl  := "00" 
Local cNvlExc	  := Space(2)
Local cRedeExc  := Space(4)
Local cPlanExc  := Space(20)   
Local cEndExc   := Space(2)
Local cDatExc   := Space(8)
                            
BAU->(dbSetOrder(1))
If !Empty(cRDASUB) .And. BAU->(MsSeek(xFilial("BAU")+cRDASUB))  
	cSubs    := "S"
	cCNPJCPF := Strzero(Val(BAU->BAU_CPFCGC),15)
//	cDtIni   := dTos(BAU->BAU_DATBLO+1)
Else
	cSubs    := "N"
	cCNPJCPF := "000000000000000"
	cDtIni   := Space(8)
Endif    
	
//RestArea(aAreaBAU)  

BAU->(dbGoto(nRecnoBAU))

Return {cSubs,cCNPJCPF,cDtIni,cMotExcl,cNvlExc,cRedeExc,cPlanExc,cEndExc,cDatExc}

//-------------------------------------------------------------------
/*/{Protheus.doc} P400INATIVO
Função para preencher o campo ID_INATIV do PTU A400
@author Lucas Nonato
@since 18/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Function P400INATIVO()
Local cRet := ''
Local cTpVinc := IIF(BAU->BAU_RECPRO == '1','2', IIF (BAU->BAU_COPCRE == '2','3','1'))
	//IIf(A400VETIPPRE()=='01' .And. !Empty(BAU->BAU_CODBLO),'S','N')
If BAU->(FieldPos('BAU_INATIV')) > 0
	If A400VETIPPRE()=='01' .And. BAU->BAU_INATIVO == '1' .And. cTpVinc == '1'
		cRet := 'S'
	Else
		cRet := 'N'
	EndIf
	
ElseIf A400VETIPPRE()=='01' .And. !Empty(BAU->BAU_CODBLO)
	cRet := 'S'
Else
	cRet := 'N'
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetPonto
Remove caracter especial para não ocorrer erro na validação do WebStart
@author Lucas Nonato
@since  07/12/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function RetPonto(cExp)

cExp := StrTran(cExp," "," ") 
cExp := StrTran(cExp," "," ")  
cExp := StrTran(cExp,"	"," ")  
cExp := StrTran(cExp,"-"," ")                                       
cExp := StrTran(cExp,"."," ")
cExp := StrTran(cExp,"´"," ") 
cExp := StrTran(cExp,","," ") 
cExp := StrTran(cExp,"("," ") 
cExp := StrTran(cExp,")"," ") 
cExp := StrTran(cExp,"/"," ") 
cExp := StrTran(cExp,"\"," ") 
cExp := StrTran(cExp,":"," ") 
cExp := StrTran(cExp,"^"," ")
cExp := StrTran(cExp,"*"," ")
cExp := StrTran(cExp,"$"," ")
cExp := StrTran(cExp,"#"," ")
cExp := StrTran(cExp,"!"," ")
cExp := StrTran(cExp,"["," ")
cExp := StrTran(cExp,"]"," ")
cExp := StrTran(cExp,"?"," ")
cExp := StrTran(cExp,";"," ")
cExp := StrTran(cExp,"ç","c")
cExp := StrTran(cExp,"`"," ")
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
cExp := StrTran(cExp,"á","a")
cExp := StrTran(cExp,"ã","a")                                     
cExp := StrTran(cExp,"à","a")
cExp := StrTran(cExp,"â","a")
cExp := StrTran(cExp,"é","e")
cExp := StrTran(cExp,"è","e")
cExp := StrTran(cExp,"ê","e")
cExp := StrTran(cExp,"í","i")
cExp := StrTran(cExp,"ì","i")
cExp := StrTran(cExp,"ó","o")
cExp := StrTran(cExp,"ò","o")
cExp := StrTran(cExp,"õ","o")
cExp := StrTran(cExp,"ô","o")
cExp := StrTran(cExp,"ú","u")
cExp := StrTran(cExp,"ù","u")
cExp := StrTran(cExp,"Á","A")
cExp := StrTran(cExp,"À","A")
cExp := StrTran(cExp,"Â","A")
cExp := StrTran(cExp,"Ã","A")
cExp := StrTran(cExp,"É","E")
cExp := StrTran(cExp,"È","E")
cExp := StrTran(cExp,"Ê","E")
cExp := StrTran(cExp,"Í","I")
cExp := StrTran(cExp,"Ì","I")
cExp := StrTran(cExp,"Ó","O")
cExp := StrTran(cExp,"Ò","O")
cExp := StrTran(cExp,"Õ","O")
cExp := StrTran(cExp,"Ô","O")
cExp := StrTran(cExp,"Ú","U")
cExp := StrTran(cExp,"Ç","C")
cExp := StrTran(cExp,"@"," ")
cExp := StrTran(cExp,"%"," ")
cExp := StrTran(cExp,"~"," ")
cExp := StrTran(cExp,"¨"," ")
cExp := StrTran(cExp,"{"," ")
cExp := StrTran(cExp,"}"," ")
cExp := StrTran(cExp,"+"," ")
cExp := StrTran(cExp,"-"," ")
cExp := StrTran(cExp,"="," ")
cExp := StrTran(cExp,"_"," ")
cExp := StrTran(cExp,"<"," ")
cExp := StrTran(cExp,">"," ")
cExp := StrTran(cExp,"&"," ")
cExp := StrTran(cExp,"|"," ")
                       
If ExistBlock("PLS500RP")
	cExp := ExecBlock("PLS500RP",.F.,.F.,{cExp})  
Endif   

Return(cExp)

//-------------------------------------------------------------------
/*/{Protheus.doc} PTUA400BLJ
Verifica tabela BLJ e retorna Indicação de doutorado ou mestrado. 

@author Lucas Nonato
@since  29/05/2017
@param  nOpcao, number, 1=Indicador de Doutorado ou Pós-doutorado; 2=Indicador de Mestrado
@version P11
/*/
//-------------------------------------------------------------------
Function PTUA400BLJ(nOpcao)
Local cRet := Space(1)
Local cSql := ""
                         
If A400VeTipPre()$ "01|05"
	cRet := "N"		
	If nOpcao == 1 .And. !Empty(BAU->BAU_INDDOU)	
		cRet := Iif(BAU->BAU_INDDOU == "1","S","N")		
	Else
			
		cSql := "SELECT BLJ_TIPO FROM " + RetSqlName("BLJ")
		cSql += " WHERE BLJ_FILIAL = '"+xFilial("BLJ")+"' "
		cSql += " AND BLJ_CODIGO = '"+BAU->BAU_CODIGO+"' "
		If nOpcao == 1
			cSql += " AND BLJ_TIPO = '3' " // Doutorado
		Else 
			cSql += " AND BLJ_TIPO = '2' " // Mestrado
		EndIf
		cSql += " AND D_E_L_E_T_ = ' ' "  
			
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBLJ",.F.,.T.)	
		
		If !TrbBLJ->(Eof()) 
			cRet := "S"		
		EndIf
		
		TrbBLJ->(dbCloseArea())
	EndIf
EndIf

Return(cRet)
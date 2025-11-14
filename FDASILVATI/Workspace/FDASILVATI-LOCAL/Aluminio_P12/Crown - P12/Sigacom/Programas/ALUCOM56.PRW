#include "Protheus.ch"
#include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM56   ³ Autor ³ Alex Borges         ³ Data ³ 14.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Ausencia de Aprovadores Projeto A025/13        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³CHAMADO³Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³14/07/2014³301935 ³ Implementação do Projeto SEA Fase II. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³03/07/2015³325418 ³ Permitir usuario para inserir ausencia³±±
±±³            ³          ³       ³ de outros aprovadores                 ³±± 
±±³            ³05/10/2015³       ³ Trazer apenas aprovadores ativos.     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    

User Function ALUCOM56()                                                        

Private cCadastro := "Ausencia de Aprovadores"
Private aRotina   := { { "Pesquisar"     ,"AxPesqui"      , 0 , 1 },;
					   { "Visualizar"    ,"AxVisual"      , 0 , 2 },;
					   { "Incluir"       ,"u_InserePCG()" , 0 , 3 },;
					   { "Alterar"       ,"u_AlteraPCG()" , 0 , 4 },;
					   { "Excluir"       ,"u_ExcluiPCG()" , 0 , 1 },;
					   { "Consulta Log"  ,"u_LogPCG()"    , 0 , 2 },;
                       { "Legenda"   	 ,"u_LegPCG()"    ,0  , 5 } }

Private _aCores := {   {"  PCG->PCG_STATUS='1' " , "BR_VERDE"	   },;
		  	           {"  PCG->PCG_STATUS='2' " , "BR_AMARELO" 	   },;
		  	           {"  PCG->PCG_STATUS='3' " , "BR_VERMELHO"  }}	

//Private _cFiltro :=	" PCG_APROV = '"+__cuserid+"'" //Alex Borges - 03/07/2015 - Chamado 325418
Private _cFiltro :=	""
Private cUsrAdm := GetMv("CE_ADMAPR") // Alex Borges  - 03/07/2015 - Chamado 325418

If !(__cuserid $ cUsrAdm) //Alex Borges - 03/07/2015 - Chamado 325418
	_cFiltro :=	" PCG_APROV = '"+__cuserid+"'"
EndIf

dbSelectArea("PCG")
dbSetOrder(1)
dbGoTop()
set filter to  &(_cFiltro)	 //Alex Borges - 03/07/2015 - Chamado 325418

//mBrowse(6,1,22,75,"PCG",,,,,,_aCores,,,,,,,,_cFiltro)
mBrowse(6,1,22,75,"PCG",,,,,,_aCores) //Alex Borges - 03/07/2015 - Chamado 325418

Return 

User Function LegPCG()

BrwLegenda("Ausencia Aprovadores","legenda",{{"BR_VERDE","Pendente"},{'BR_AMARELO',"Em Vigencia"},;
{'BR_VERMELHO',"Processado"}})   

Return(.T.)


User Function InserePCG  

//Chamada da funcao AxInclui
nOpcA := AxInclui('PCG',PCG->(Recno()),3,,,,'U_COM56INC()',.F.,,,,,,.T.,,,,,)


If nOpcA = 1
	//Eporta a ausencia para todas as filiais
	ExportPCD("I",PCG->PCG_DTINIC, PCG->PCG_DTFIM, PCG->PCG_APROV,PCG->PCG_APROV1,PCG->PCG_STATUS,PCG->PCG_DATA)
	//Insere log
	Inserelog("I") 

EndIf

Return

User Function ExcluiPCG  

Private nPCGIni := PCG->(Recno())

If MsgYesNo("Deseja continuar ?" ,"AVISO") 
	
	//Valida a exclusao
	If u_COM56EXC()
		dbSelectArea("PCG")
	  	DbGoTo(nPCGIni)
		RecLock("PCG",.F.)
		PCG->(dbDelete())
		MsUnlock()		         
		
		// Grava Log
	 	InsereLog("E")
		
		//Atualiza a tela do usuario
		Set Filter to &(_cFiltro)
	 	
	EndIf
		
EndIf

Return

User Function COM56EXC()

Private aEmpresas := {}
Private nIDPCG    := PCG->(Recno())

cUsrAdm := GetMv("CE_ADMAPR") // Alex Borges  - 03/07/2015 - Chamado 325418 

lRet := .T.            

	If PCG->PCG_STATUS = '3'
		MsgAlert("Não é permitido excluir uma ausencia já processada!")
		lRet := .F.
		Return lRet
	EndIf
	
	If !(__cuserid $ cUsrAdm) // Alex Borges  - 03/07/2015 - Chamado 325418 
		If PCG->PCG_APROV <> __cuserid    
			MsgAlert("Não é permitido alterar ausencia de outro aprovador!")
			lRet := .F.
			Return lRet
		EndIf 
	EndIF
	
	// Verifica se a ausencia do aprovador esta em vigencia
	If (Date() >= PCG->PCG_DTINIC) .AND. Date() <= PCG->PCG_DTFIM
	    lRet:= MudaAprov(PCG->PCG_DTINIC,PCG->PCG_DTFIM)
	EndIf
    
    If lRet
            	
    	// Busca as empresas que processa a ausencia
    	aEmpresas     := CTBSplit(GETMV("CE_EMPRAUS"), ",")
		cEmprAnterior := cEmpAnt
		cFilAnterior  := cFilAnt
		_aArea        := GetArea()
		
		// Para cada empresa processa a ausencia		
		For i:= 1 To Len(aEmpresas)
			cEmpr := aEmpresas[i]
			RpcSetType(03) // Nao consome licenca
			RpcSetEnv(cEmpr,"01") // Prepara ambiente
        	Processa( { || u_AusenVol(cValToChar(nIDPCG)) },"Voltando alçada do aprovador..." )
		   	RpcClearEnv() // Fecha Ambiente
		Next i
    	
    	RestArea(_aArea)
		RpcSetEnv(cEmprAnterior,cFilAnterior) //Restaura o ambiente do usuario

    	    	
    	//Eporta a ausencia para todas as filiais
		ExportPCD("E",PCG->PCG_DTINIC,PCG->PCG_DTFIM,PCG->PCG_APROV,PCG->PCG_APROV1,PCG->PCG_STATUS,PCG->PCG_DATA)
		//Insere log
		Inserelog("E") 
	
    EndIf

Return lRet


User Function COM56INC()
lRet := .T.

If MsgYesNo("Deseja continuar ?" ,"AVISO")
	// Grava informações do usuario
	M->PCG_USER := UPPER(Alltrim(cUserName))
	M->PCG_DATA := date()
Else
	lRet := .F.
EndIf

Return lRet 

User Function AlteraPCG  

nOpcA   := 0  
cUsrAdm := GetMv("CE_ADMAPR") // Alex Borges  - 03/07/2015 - Chamado 325418 

If PCG->PCG_STATUS = '3'
	MsgAlert("Não é permitido alterar uma ausencia já processada!")
	lRet := .F.
	Return lRet
Else
	If !(__cuserid $ cUsrAdm) // Alex Borges  - 03/07/2015 - Chamado 325418 
		If PCG->PCG_APROV <> __cuserid
			MsgAlert("Não é permitido alterar ausencia de outro aprovador!")
			lRet := .F.
			Return lRet
		EndIf
	EndIf
	
	cFil    := PCG->PCG_FILIAL
	dDtInic := PCG->PCG_DTINIC
	dDtFim  := PCG->PCG_DTFIM 
	cAprov  := PCG->PCG_APROV
	cAprov1 := PCG->PCG_APROV1
	cStatus := PCG->PCG_STATUS
	dData   := PCG->PCG_DATA

	//Chamada da funcao AxAltera
	nOpcA := AxAltera('PCG',PCG->(Recno()),4,,,,,"U_COM56ALT()")
EndIf

If nOpcA = 1 

	//Eporta a ausencia para todas as filiais
	ExportPCD("A",dDtInic, dDtFim, cAprov,cAprov1,cStatus,dData) 
	//Insere log
	Inserelog("A") 

EndIf
 	
Return


User Function COM56ALT()
lRet := .T.

If MsgYesNo("Deseja continuar ?" ,"AVISO")
 	
 	// Verifica se houve alteração das informações
	If (PCG->PCG_DTINIC <> M->PCG_DTINIC) .OR. (PCG->PCG_DTFIM <> M->PCG_DTFIM)
 	
	 	// Verifica se a ausencia do aprovador esta em vigencia
		If (Date() >= M->PCG_DTINIC) .AND. Date() <= M->PCG_DTFIM
			lRet:= MudaAprov(M->PCG_DTINIC,M->PCG_DTFIM)
		EndIf
	 	
	 	// Grava informações do usuario
	 	M->PCG_USER := UPPER(Alltrim(cUserName))
	 	M->PCG_DATA := date()
 	EndIf 	
Else
	lRet := .F.
EndIf

Return lRet


User Function VldDtIni

lRet:= .T.

If M->PCG_DTINIC < date()
	MsgAlert("Não é possivel inserir periodo retroativo!")
	lRet := .F.
Else
	If ALTERA
		// Valida se o usuário pode alterar a data inicial
		If PCG->PCG_STATUS = '2'
			If PCG->PCG_DTINIC <> M->PCG_DTINIC
				MsgAlert("A ausencia esta em vigencia, não é permitido alterar a data inicial!")
				lRet := .F.
			EndIf
		EndIF
	EndIf
EndIf



Return lRet

User Function ValidAus()

lRet    := .T.
cDtIni  := IIF(EMPTY(M->PCG_DTINIC),dToS(M->PCG_DTFIM),dToS(M->PCG_DTINIC))
cDtFim  := IIF(EMPTY(M->PCG_DTFIM),dToS(M->PCG_DTINIC),dToS(M->PCG_DTFIM))

//Verifica o periodo de ausencia
If !Empty(M->PCG_DTINIC) .and. !Empty(M->PCG_DTFIM)
	 nQtdDias := M->PCG_DTFIM - M->PCG_DTINIC
	 nQtdMin  := GETMV("CE_QTDIAMI")
	 If nQtdDias+1 < nQtdMin
	 	MsgAlert("O Periodo de ausência deverá ser no mínimo de "+cValToChar(nQtdMin)+" dias.")
		lRet := .F.
	EndIf
EndiF


// Verifica se ja existe lançamento para o aprovador no periodo	      	
cQuery := "  SELECT DISTINCT 1 "
cQuery += "    FROM " +RetSqlName('PCG')
cQuery += "   WHERE PCG_FILIAL = '"+xFilial("PCG")+"'
If M->PCG_DTINIC = M->PCG_DTFIM
	cQuery += "    AND '"+dToS(M->PCG_DTFIM)+"' BETWEEN PCG_DTINIC AND PCG_DTFIM "
Else
	cQuery += "     AND ( PCG_DTINIC BETWEEN '"+cDtIni+"' AND '"+cDtFim+"'       
	cQuery += "     OR  PCG_DTFIM BETWEEN '"+cDtIni+"' AND '"+cDtFim+"')
EndIf
cQuery += "     AND ( PCG_APROV IN ( '"+M->PCG_APROV+"','"+M->PCG_APROV1+"'  )
cQuery += "     OR PCG_APROV1 IN (  '"+M->PCG_APROV+"','"+M->PCG_APROV1+"' ))
If Altera
	cQuery += "     AND R_E_C_N_O_ <> '"+cValToChar(PCG->(Recno()))+"'
Endif
cQuery += "     AND D_E_L_E_T_ <> '*'

DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBPCG", .F., .F. )
DbSelectArea("TRBPCG")
Do While TRBPCG->(!Eof())
	MsgAlert("Ja existe lançamento para o aprovador e/ou substituto para este periodo!")
	lRet := .F.
	TRBPCG->(dbSkip())
EndDo
TRBPCG->(dbCloseArea())
                                 
If lRet
	//Verifica se o aprovador possui Alçada e Limite
	lRet := u_ChkAprov(M->PCG_APROV)
EndIf

Return lRet


Static Function MudaAprov(dtinicio, dtfim)

lRet := .T.

If MsgYesNo("O aprovador "+PCG->PCG_APROV+" esta ausente desde a data "+dToc(dtinicio)+", deseja continuar mesmo assim?" ,"AVISO")
	lRet := .T.
Else
	lRet := .F.
EndIf

Return lRet 


User Function ChkAprov(cAprovador)

lRet := .T.

If !Empty(cAprovador)
	dbSelectArea("SAK")
	dbSetOrder(2)
	If !dbSeek(xFilial("SAK")+M->PCG_APROV)
		Alert("Aprovador Não Cadastrado!")
		lRet := .F.
	EndIf
EndIf

Return lRet  

User Function ValidSub(cAprov,cAprov1)
// Hierarquia = 0-Supervisor; 1-Gerente; 2-Diretor; 3-Presidente

lRet := .T.
cUsrAdm := GetMv("CE_ADMAPR") // Alex Borges  - 03/07/2015 - Chamado 325418 

If !Empty(cAprov1)                              
	//Verifica se o substituto nao é o mesmo do aprovador
	If cAprov = cAprov1
		Alert("O aprovador substituto não podera substituir ele mesmo!")
		Return .F.
	EndIf
	
	// Verifica se existe o aprovador substituto
	dbSelectArea("SAK")
	dbSetOrder(2)
	If !dbSeek(xFilial("SAK")+cAprov1)
		Alert("Aprovador Não Cadastrado!")
		Return .F.
	EndIf
EndIf

//Verifica se o substituto ja esta sendo utilizado no periodo
If !(u_ValidAus())
	Return .f.
EndIf
// Verifica se o aprovador substituto esta 1 nivel acima da hierarquia do aprovador substituido
nHier  := Val(POSICIONE("SAK",2,xFilial("SAK")+cAprov,"AK_A_HIERA")) // Hierarquia do aprovador
nHier1 := Val(POSICIONE("SAK",2,xFilial("SAK")+cAprov1,"AK_A_HIERA"))// Hierarquia do aprovador Substituto

If nHier <> 3
	If (nHier1 > nHier) .OR. (nHier - nHier1) > 1
		Alert("O(a) aprovador(a) "+cAprov1+" nao esta 1 nivel abaixo!")
		lRet := .F.	
	Else
		// Verifica se o aprovador substituto pertence aos subordinado do aprovador, ou é subordinado do superior do aprovador.  
		//Alex 17/09/2014 - Chamado 301935 Acrescentado o campo AK_A_SUBST
		cQuery := "SELECT DISTINCT AK_USER, AK_NOME " 
		cQuery += "  FROM "+RetSQLName("SAK")
        If __cuserid $ cUsrAdm // Alex Borges  - 03/07/2015 - Chamado 325418 
        	cQuery += " WHERE AK_USER <> '"+M->PCG_APROV+"' "
		Else	
			cQuery += " WHERE AK_USER <> '"+__cuserid+"' "
		EndIf
		cQuery += "   AND D_E_L_E_T_ <> '*' " 
		cQuery += "   AND AK_A_HIERA <> '3' "
		cQuery += "   AND AK_USER = '"+cAprov1+"' "
		cQuery += "   AND Concat(AK_FILIAL,AK_A_SUBST) IN ( SELECT Concat(AK_FILIAL,AK_A_SUBST) "
		cQuery += "                       					  FROM "+RetSQLName("SAK")
		If __cuserid $ cUsrAdm // Alex Borges  - 03/07/2015 - Chamado 325418 
        	cQuery += "                                          WHERE AK_USER = '"+M->PCG_APROV+"' "
		Else	
			cQuery += "                                          WHERE AK_USER = '"+__cuserid+"' "
		EndIf	
		cQuery += "                                            AND AK_A_SUBST <> ' ' "
		cQuery += "                                            AND D_E_L_E_T_ <> '*' ) "
		cQuery += "UNION "
		cQuery += "SELECT DISTINCT AK_USER, AK_NOME  "
		cQuery += "  FROM "+RetSQLName("SAK")
		cQuery += " WHERE D_E_L_E_T_ <> '*' " 
		cQuery += "   AND AK_A_HIERA <> '3' "
		cQuery += "   AND AK_USER = '"+cAprov1+"' "
		cQuery += "   AND Concat(AK_FILIAL,AK_A_SUBST) IN ( SELECT Concat(AK_FILIAL,AK_COD) "
		cQuery += "                      					  FROM "+RetSQLName("SAK")
		If __cuserid $ cUsrAdm // Alex Borges  - 03/07/2015 - Chamado 325418 
        	cQuery += "                                          WHERE AK_USER = '"+M->PCG_APROV+"' "
		Else	
			cQuery += "                                          WHERE AK_USER = '"+__cuserid+"' "
		EndIf
		cQuery += "                     					   AND D_E_L_E_T_ <> '*' ) "
		
		DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBSUB", .F., .F. )
		DbSelectArea("TRBSUB")
		If TRBSUB->(Eof())
			cNomSup := POSICIONE("SAK",2,xFilial("SAK")+cAprov1,"AK_NOME")
			MsgAlert("O(A) Aprovador(a) substituto(a) não é subordinado(a) do(da) "+ALLTRIM(PCG->PCG_NOMAP)+", e nem subordinado do superior do "+ALLTRIM(cNomSup)+"!")
			lRet := .F.
		EndIf
		TRBSUB->(dbCloseArea())
	EndIf
Else
	//Verifica quais aprovadores poderão ser substituto do presidente
	If !(cAprov1 $ GETMV("CE_SUBPRES"))
		Alert("Somente os aprovadores "+GETMV("CE_SUBPRES")+" poderao ser substituto do Presidente!")	
		lRet := .F.	
	EndIf
EndIf

If lRet
	// Verifica se o aprovador substituto possui alçada e limite
	lRet := u_ChkAprov(cAprov1)
EndIf

Return lRet 


Static Function InsereLog(cAcao) 

// Grava os registros de Log
dbSelectArea("PCE")
RecLock("PCE",.T.)
PCE->PCE_FILIAL := PCG->PCG_FILIAL 
PCE->PCE_IDPCG  := cValToChar(PCG->(Recno()))
PCE->PCE_TIPO   := cAcao 
PCE->PCE_DATA   := dtoc(DATE())+" "+ Time()
PCE->PCE_USER   := UPPER(Alltrim(cUserName))
PCE->PCE_DTINIC := PCG->PCG_DTINIC
PCE->PCE_DTFIM  := PCG->PCG_DTFIM
PCE->PCE_APROV  := PCG->PCG_APROV
PCE->PCE_APROV1 := PCG->PCG_APROV1
MsUnlock()

Return 


User Function LogPCG

//Busca os registros de Log da ausência
_cQuery :=" SELECT *" 
_cquery +="   FROM " +Retsqlname("PCE") 
_cquery +="  WHERE PCE_IDPCG ='"+cValToChar(PCG->(Recno()))+"'"
_cQuery +="   AND D_E_L_E_T_<>'*' "
_cQuery +="  ORDER BY R_E_C_N_O_ "
    
_cQuery := ChangeQuery(_cQuery) 
       
If ( Select ( "TRBPCE" ) <> 0 )
	dbSelectArea ("TRBPCE")
    dbCloseArea()
Endif                       
      
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBPCE", .F.)                  

_aPCG :={}
While !TRBPCE->(eof())
	cTipo := ""
	If TRBPCE->PCE_TIPO = 'I'
		cTipo = "Inclusao"
	ElseIf TRBPCE->PCE_TIPO = 'A'
		cTipo := "Alteracao"
	Else
		cTipo := "Exclusao"	
	EndIf
	
	aadd(_aPCG,;
    {cTipo,Alltrim(TRBPCE->PCE_DATA),ALLTRIM(lower(TRBPCE->PCE_USER)),Dtoc(Stod(TRBPCE->PCE_DTINIC)),Dtoc(Stod(TRBPCE->PCE_DTFIM)),;
    ALLTRIM(TRBPCE->PCE_APROV),ALLTRIM(TRBPCE->PCE_APROV1)})
       
    TRBPCE->(dbskip())
end                           
  
nList:= 1
DEFINE MSDIALOG _oDlg FROM 0,0 TO 350,908 PIXEL TITLE "Log de Registros"
@ 10,10 LISTBOX oList VAR _cVar FIELDS HEADER ;
"Tipo" , "Data" ,"Usuario","Data Inicio", "Data Fim", "Aprovador","Aprovador Substituto"  SIZE 440,130 OF _oDlg PIXEL
oList:SetArray( _aPCG )
oList:bLine := {|| {_aPCG[oList:nAt,1] ,;
                    _aPCG[oList:nAt,2] ,;
                    _aPCG[oList:nAt,3] ,;
                    _aPCG[oList:nAt,4] ,;
                    _aPCG[oList:nAt,5] ,;
                    _aPCG[oList:nAt,6] ,;
                    _aPCG[oList:nAt,7] }} 
        
oButton:=tButton():New(145,390,"OK",_oDlg,{||_oDlg:End()},50,20,,,,.T.)
ACTIVATE MSDIALOG _oDlg CENTERED
  
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM56CP ³ Autor ³ Alex Borges(MR)        ³ Data ³ 15/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Padrao de usuarios aprovadores    					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function COM56CP()

//Variaveis Locais
Local bRet := .F.

//Variaveis Privadas
Private cCodigo := &(readvar())
Private cDesc   := POSICIONE("SAK",2,xFilial("SAK")+cCodigo,"AK_NOME")
Private cAlias1 := "TRBSAK" 

//Chama funcao para filtragem dos dados
MsAguarde( { || bRet := COM56FIL() }, "Usuario dos Aprovadores", "Aguarde... Filtrando as Tabelas...", .T. )

//Fecha o Alias
If Select(cAlias1) > 0
	(cAlias1)->(dbCloseArea())
EndIf
 
Return(bRet)

Static Function COM56FIL()

//Variaveis Locais 
Local cQuery := ""
Local nList  := 0
Local _lRet  := .T.

//Variaveis Privadas
Private _bRet     := .F.
Private oDlgSAK   := nil
Private aDadosSAK := {}

cUsrAdm := GetMv("CE_ADMAPR") // Alex Borges  - 03/07/2015 - Chamado 325418 
 
//Query para filtrar os aprovadores
//Alex 17/09/2014 - Chamado 301935 Acrescentado o campo AK_A_SUBST
//cQuery := "SELECT DISTINCT AK_USER, AK_NOME, AK_A_HIERA"  //Alex Borges 18/09/2015 - Chamado 325418 
cQuery := "SELECT DISTINCT AK_USER, AK_NOME " 
cQuery += "  FROM "+RetSQLName("SAK")
If __cuserid $ cUsrAdm //Alex Borges - 03/07/2015 - Chamado 325418
	cQuery += " WHERE AK_USER <> '"+M->PCG_APROV+"' "
Else
	cQuery += " WHERE AK_USER <> '"+__cuserid+"' "
EndIf
cQuery += "   AND AK_A_HIERA <> '3'
cQuery += "   AND D_E_L_E_T_ <> '*' " 
cQuery += "   AND AK_MSBLQL <> '1' " // Alex Borges -05/10/2015 - Chamado - 325418 
//cQuery += "   AND Concat(AK_FILIAL,AK_A_SUBST) IN ( SELECT Concat(AK_FILIAL,AK_A_SUBST) "//Alex Borges 18/09/2015 - Chamado 325418 
cQuery += "   AND Concat(Concat(AK_FILIAL,AK_A_SUBST),AK_A_NIVEL) IN ( SELECT Concat(Concat(AK_FILIAL,AK_A_SUBST),AK_A_NIVEL) "
cQuery += "                       					  FROM "+RetSQLName("SAK")
If __cuserid $ cUsrAdm //Alex Borges - 03/07/2015 - Chamado 325418
	cQuery += "                					         WHERE AK_USER = '"+M->PCG_APROV+"' ""
Else
	cQuery += "                					         WHERE AK_USER = '"+__cuserid+"' ""
EndIf
cQuery += "                        					   AND AK_A_SUBST <> ' ' "
cQuery += "                        					   AND D_E_L_E_T_ <> '*' ) "
cQuery += "UNION "
//cQuery += "SELECT DISTINCT AK_USER, AK_NOME,AK_A_HIERA  "  //Alex Borges 18/09/2015 - Chamado 325418 
cQuery += "SELECT DISTINCT AK_USER, AK_NOME  "
cQuery += "  FROM "+RetSQLName("SAK")
cQuery += " WHERE D_E_L_E_T_ <> '*'  " 
cQuery += "   AND AK_A_HIERA <> '3'
cQuery += "   AND AK_MSBLQL <> '1' " // Alex Borges -05/10/2015 - Chamado - 325418 
//cQuery += "   AND Concat(AK_FILIAL,AK_A_SUBST) IN ( SELECT Concat(AK_FILIAL,AK_COD) "  //Alex Borges 18/09/2015 - Chamado 325418 
cQuery += "   AND Concat(Concat(AK_FILIAL,AK_A_SUBST),AK_A_NIVEL) IN ( SELECT Concat(Concat(AK_FILIAL,AK_COD),AK_A_NIVEL)"
cQuery += "                       					  FROM "+RetSQLName("SAK")
If __cuserid $ cUsrAdm //Alex Borges - 03/07/2015 - Chamado 325418
	cQuery += "                					         WHERE AK_USER = '"+M->PCG_APROV+"' ""
Else
	cQuery += "                					         WHERE AK_USER = '"+__cuserid+"' ""
EndIf
cQuery += "                        					   AND D_E_L_E_T_ <> '*' ) "
cQuery += "   ORDER BY AK_NOME " 

cAlias1:= CriaTrab(Nil,.F.)
DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cAlias1, .F., .T.)

//Valida se ha registros
(cAlias1)->(dbGoTop())
If (cAlias1)->(Eof())
	Aviso( "Usuario dos aprovadores" , "Não existem dados a consultar", {"Ok"} )
	Return .F.
Endif

//Grava registros e monta array 
While (cAlias1)->(!Eof())
	// Se for o presidente 	verifica os diretores que podem substitui-lo
	If __cuserid $ cUsrAdm //Alex Borges - 03/07/2015 - Chamado 325418
		nHier  := POSICIONE("SAK",2,xFilial("SAK")+M->PCG_APROV,"AK_A_HIERA") // Hierarquia do aprovador
	Else
		nHier  := POSICIONE("SAK",2,xFilial("SAK")+__cuserid,"AK_A_HIERA") // Hierarquia do aprovador
	EndIf
	
	
	If nHier = '3'
		If (ALLTRIM((cAlias1)->AK_USER) $ GETMV("CE_SUBPRES"))
			aAdd( aDadosSAK, { (cAlias1)->AK_USER, (cAlias1)->AK_NOME } )
		EndIf
	Else
		aAdd( aDadosSAK, { (cAlias1)->AK_USER, (cAlias1)->AK_NOME } )
	EndIf
	(cAlias1)->(dbSkip())

End

If Len(aDadosSAK) = 0  //Alex Borges - 03/07/2015 - Chamado 325418
	aAdd( aDadosSAK, { "", "" })	
EndIf

//Controle para posicionar a tela na tabela ja preenchida 
nList := aScan(aDadosSAK, {|x| alltrim(x[2]) == Alltrim(cCodigo)})
Iif(nList = 0,nList := 1,nList)
 
//Montagem da Tela
Define MsDialog oDlgSAK Title "Usuario dos Aprovadores" From 0,0 To 280, 500 Of oMainWnd Pixel
@ 5,5 LISTBOX oLstSAK VAR lVarMat Fields HEADER "Cod Usuario", "Descrição" SIZE 245,110 On DblClick ( COM56OK(oLstSAK:nAt, @aDadosSAK, @_bRet) ) OF oDlgSAK PIXEL
 
oLstSAK:SetArray(aDadosSAK)
oLstSAK:nAt := nList
oLstSAK:bLine := { || {aDadosSAK[oLstSAK:nAt,1], aDadosSAK[oLstSAK:nAt,2]}}
 
DEFINE SBUTTON FROM 122,5   TYPE 1  ACTION COM56OK(oLstSAK:nAt, @aDadosSAK, @_bRet) ENABLE OF oDlgSAK
DEFINE SBUTTON FROM 122,40  TYPE 2  ACTION oDlgSAK:End() ENABLE OF oDlgSAK
 
Activate MSDialog oDlgSAK Centered
 
Return _bRet
 
Static Function COM56OK(_nPos, aDadosSAK, _bRet)

//Atualiza as variaveis
_bRet    := .T. 
_cCodUsr := aDadosSAK[_nPos,1]

//Fecha a tela da consulta F3
oDlgSAK:End()
 
Return

//Variavel estatica que retorna para a consulta
Static _cCodUsr := Space(03)

User Function COM56RET()
Return(_cCodUsr)  


Static Function ExportPCD(cTipo,dDtInic,dDtFim,cAprov,cAprov1,cStatus,dData)
// cTipo := E-Exclusao ; A-Alteraçao ; I-Inclusao

aEmpresas   := CTBSplit(GETMV("CE_EMPRAUS"), ",")

For i:= 1 To Len(aEmpresas)
	
	If cEmpAnt = aEmpresas[i]
		If cTipo <> "E" 
			cQuery := " SELECT AK_FILIAL, AK_COD "
			cQuery += "   FROM "+RetSqlName('SAK')+" " 
			cQuery += " WHERE AK_USER = '"+cAprov+"' "
			cQuery += "   AND D_E_L_E_T_ <> '*' "
			cQuery += "   ORDER BY AK_FILIAL, AK_COD "
			
			DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB1", .F., .F. )
			DbSelectArea("TRB1")
			Do While TRB1->(!Eof())
					
				//Busca o código de aprovador substituto para a filial
				cAprov1a:= POSICIONE("SAK",2,TRB1->AK_FILIAL+cAprov1,"AK_COD")
				
				If !Empty(cAprov1a)
					If cTipo = "I"
						dbSelectArea("PCD")
						dbSetOrder(1)
						If !dbSeek(TRB1->AK_FILIAL+DTOS(dDtInic)+DTOS(dDtFim)+TRB1->AK_COD)
							RecLock("PCD",.T.)
							PCD->PCD_FILIAL := TRB1->AK_FILIAL
							PCD->PCD_DTINIC := dDtInic
							PCD->PCD_DTFIM  := dDtFim
							PCD->PCD_APROV  := TRB1->AK_COD
							PCD->PCD_APROV1 := cAprov1a
							PCD->PCD_STATUS := cStatus
							PCD->PCD_DATA   := dData
							PCD->PCD_IDPCG  := cValToChar(PCG->(Recno()))
							MsUnlock()
						EndIf
					ElseIf cTipo = "A"
						dbSelectArea("PCD")
						dbSetOrder(2)
						If dbSeek(TRB1->AK_FILIAL+cValToChar(PCG->(Recno())))
							RecLock("PCD",.F.)
							PCD->PCD_DTINIC := PCG->PCG_DTINIC
							PCD->PCD_DTFIM  := PCG->PCG_DTFIM
							PCD->PCD_APROV1 := cAprov1a
							PCD->PCD_STATUS := PCG->PCG_STATUS
							PCD->PCD_DATA   := PCG->PCG_DATA 
							MsUnlock()
						Else
							RecLock("PCD",.T.)
							PCD->PCD_FILIAL := TRB1->AK_FILIAL
							PCD->PCD_DTINIC := dDtInic
							PCD->PCD_DTFIM  := dDtFim
							PCD->PCD_APROV  := TRB1->AK_COD
							PCD->PCD_APROV1 := cAprov1a
							PCD->PCD_STATUS := cStatus
							PCD->PCD_DATA   := dData
							PCD->PCD_IDPCG  := cValToChar(PCG->(Recno()))
							MsUnlock()
						EndIf
					
					EndIf
				EndIf
				TRB1->(dbSkip())
			EndDo
			TRB1->(dbCloseArea())
		Else
			//IdPCG := cValToChar(PCG->(Recno()))
			_cUpdate := " UPDATE "+RetSqlName('PCD')+" SET D_E_L_E_T_ = '*' "
			_cUpdate += " WHERE PCD_IDPCG = '"+cValToChar(nIDPCG)+"' "
			           
			If TCSQLExec(_cUpdate) != 0
				Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar a Tabela PCD. '"+TCSQLERROR()})
			Else
				TcSqlExec( "COMMIT" )
			EndIf			
		EndIf
	Else
		If cTipo <> "E"
			_cAlsSAK    := GetNextAlias()
			_cModo      := "" 
			If !EmpOpenFile(_cAlsSAK,"SAK",1,.T.,aEmpresas[i],@_cModo)
				MsgInfo( "Falha na abertura do cadastro aprovadores da empresa "+aEmpresas[i]+".  Processo abortado!!!" , "Abortado" )
				Return
			Else
				_aAreaSAK := (_cAlsSAK)->(GetArea())
			EndIf
			
			_cAlsPCD    := GetNextAlias()
			_cModo      := ""
			If !EmpOpenFile(_cAlsPCD,"PCD",1,.T.,aEmpresas[i],@_cModo)
				MsgInfo( "Falha na abertura do cadastro aprovadores da empresa "+aEmpresas[i]+".  Processo abortado!!!" , "Abortado" )
				Return
			Else
				_aAreaPCD := (_cAlsPCD)->(GetArea())
			EndIf
			
		
			cQuery := " SELECT AK_FILIAL, AK_COD "
			cQuery += "   FROM ALUMINIO.SAK"+aEmpresas[i]+"0 " 
			cQuery += " WHERE AK_USER = '"+cAprov+"' "
			cQuery += "   AND D_E_L_E_T_ <> '*' "
			cQuery += "   ORDER BY AK_FILIAL, AK_COD "
			
			DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB1", .F., .F. )
			DbSelectArea("TRB1")
			Do While TRB1->(!Eof())
					
				//Busca o código de aprovador substituto para a filial
				cAprov1a:= POSICIONE(_cAlsSAK,2,TRB1->AK_FILIAL+cAprov1,"AK_COD")
				
				If !Empty(cAprov1a)
					If cTipo = "I"
						dbSelectArea(_cAlsPCD)
						dbSetOrder(1)
						If !dbSeek(TRB1->AK_FILIAL+DTOS(dDtInic)+DTOS(dDtFim)+TRB1->AK_COD)
							RecLock(_cAlsPCD,.T.)
							(_cAlsPCD)->PCD_FILIAL := TRB1->AK_FILIAL
							(_cAlsPCD)->PCD_DTINIC := dDtInic
							(_cAlsPCD)->PCD_DTFIM  := dDtFim
							(_cAlsPCD)->PCD_APROV  := TRB1->AK_COD
							(_cAlsPCD)->PCD_APROV1 := cAprov1a
							(_cAlsPCD)->PCD_STATUS := cStatus
							(_cAlsPCD)->PCD_DATA   := dData
							(_cAlsPCD)->PCD_IDPCG  := cValToChar(PCG->(Recno()))
							MsUnlock()
						EndIf
					ElseIf cTipo = "A"
						dbSelectArea(_cAlsPCD)
						dbSetOrder(2)
						If dbSeek(TRB1->AK_FILIAL+cValToChar(PCG->(Recno())))
							RecLock(_cAlsPCD,.F.)
							(_cAlsPCD)->PCD_DTINIC := PCG->PCG_DTINIC
							(_cAlsPCD)->PCD_DTFIM  := PCG->PCG_DTFIM
							(_cAlsPCD)->PCD_APROV1 := cAprov1a
							(_cAlsPCD)->PCD_STATUS := PCG->PCG_STATUS
							(_cAlsPCD)->PCD_DATA   := PCG->PCG_DATA 
							MsUnlock()
						Else
							RecLock(_cAlsPCD,.T.)
							(_cAlsPCD)->PCD_FILIAL := TRB1->AK_FILIAL
							(_cAlsPCD)->PCD_DTINIC := dDtInic
							(_cAlsPCD)->PCD_DTFIM  := dDtFim
							(_cAlsPCD)->PCD_APROV  := TRB1->AK_COD
							(_cAlsPCD)->PCD_APROV1 := cAprov1a
							(_cAlsPCD)->PCD_STATUS := cStatus
							(_cAlsPCD)->PCD_DATA   := dData
							(_cAlsPCD)->PCD_IDPCG  := cValToChar(PCG->(Recno()))
							MsUnlock()
						EndIf
					
					EndIf
				EndIf
				TRB1->(dbSkip())
			EndDo
			TRB1->(dbCloseArea())
			RestArea(_aAreaSAK)
			RestArea(_aAreaPCD)	
		Else
			//IdPCG := cValToChar(PCG->(Recno()))
			_cUpdate := " UPDATE PCD"+aEmpresas[i]+"0 SET D_E_L_E_T_ = '*' "
			_cUpdate += " WHERE PCD_IDPCG = '"+cValToChar(nIDPCG)+"' "
			           
			If TCSQLExec(_cUpdate) != 0
				Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar a Tabela PCD. '"+TCSQLERROR()})
			Else
				TcSqlExec( "COMMIT" )
			EndIf
		EndIf
	EndIf
Next i

Return

User Function VldSuper(cAprov,cAprovSup)

lRet := .T.

cHier1 := M->AK_A_HIERA //U_RetHiera("02",cAprov)
cHier2 := U_RetHiera("02",cAprovSup)
cNom1  := ALLTRIM(POSICIONE("SAK",1,xFilial("SAK")+cAprov,"AK_NOME"))
cNom2  := ALLTRIM(POSICIONE("SAK",1,xFilial("SAK")+cAprovSup,"AK_NOME"))

If Empty(cHier1)
	Alert("Preencher a hierarquia do aprovador!")
	lRet := .F.
EndIf


If cHier1 <> '3'
	If cHier2 <= cHier1
		Alert("O(A) Aprovador(a) "+cNom2+" não está cadastrado com uma hierarquia maior que o(a) aprovador(a) "+cNom1+".")
		lRet := .F.
	EndIf 
Else
	If cAprov <> cAprovSup
		Alert("O(A) Aprovador(a) "+cNom2+" é presidente, não tem superior. O superior deve ser o mesmo código do aprovador!")
		lRet := .F.
	EndIf
EndIf


Return lRet

// Alex Borges  - 03/07/2015 - Chamado 325418            
User Function VldAprov

lRet := .T.

cUsrAdm := GetMv("CE_ADMAPR") 

If !(__cuserid $ cUsrAdm)  
	If M->PCG_APROV <> __cuserid    
		MsgAlert("Não é permitido definir ausência de outro aprovador!")
		lRet := .F.
		Return lRet
	EndIf 
EndIF

If !u_ChkAprov(M->PCG_APROV)
	lRet := .F.
	Return lRet	
EndIf

Return lRet


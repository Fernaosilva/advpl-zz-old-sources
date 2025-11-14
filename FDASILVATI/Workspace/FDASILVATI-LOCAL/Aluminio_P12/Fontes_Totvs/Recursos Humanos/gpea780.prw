#INCLUDE "PROTHEUS.CH"                       
#INCLUDE "RWMAKE.CH"  
#INCLUDE "GPEA780.CH"
#INCLUDE "TOPCONN.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao   ≥ GPEA780  ≥ Autor ≥Marcos Kato                      ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao≥ Manutencao do Balanco Social - Filial a ser processada               ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data     ≥   BOPS    ≥  Motivo da Alteracao                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Marcos Kato ≥22/10/08  ≥           ≥Insercao M0_DSCCNA-Descr.Ativ.Economica e   ≥±±
±±≥            ≥          ≥           ≥M0_DSCCNA-Descr.Nat.Jur.                    ≥±±
±±≥Francisco Jr≥18/12/09  ≥0029905/09 ≥Compatibilizar fonte com Gestao Corporativa ≥±±
±±≥Alex Fagunde≥09/01/11  ≥000171/2011≥Adaptacao Novas Interfaces 11.5. Controle   ≥±±
±±≥            ≥          ≥           ≥MsAdvSize, para redimensionamento telas.    ≥±± 
±±≥Emerson Camp≥30/06/11  ≥013705/2011≥Ajustado apenas dois buttons que estvam     ≥±±
±±≥            ≥          ≥           ≥sobrepondo borda ou muito colado            ≥±±  
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±≥ Uso     ≥ Microsiga						                                       ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GPEA780()
Local nOpca:=0
Local aAdvSize		:= {}
Local aInfoAdvSize  := {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}
Local bParam		:= { || NIL }			//-- Botao Parametros

Private ccadastro	:= STR0001
Private aSays 	  	:= {}, aButtons  	:= {}           
Private nCnt:=0
Private cParFilial	:= cFilAnt, cParAnoBas	:=Substr(Dtos(dDataBase),1,4),cEmail:=Space(30)

//==================================================================================================================
//Montagem da Tela Inicial
//==================================================================================================================

/*
⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥ Monta as Dimensoes dos Objetos         							   ≥
¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]		:=	(aAdvSize[5]/100) * 60	//horizontal
aAdvSize[6]		:=  (aAdvSize[6]/100) * 70	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord		:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*85), (((aObjSize[1,4])/100)*90) }	//1,3 Vertical /1,4 Horizontal

DEFINE FONT oFont NAME "Arial" SIZE 8,-11 BOLD
DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	@ aObjSize[1,1]+5 , aObjSize[1,2]+5 GROUP oGroup TO ((aAdvSize[6]/100)*40), ((aAdvSize[5]/100)*50) LABEL OemToAnsi("") OF oDlg PIXEL
	oGroup:oFont:= oFont
	@ aObjSize[1,1]+15	,aObjSize[1,2]+10 SAY   OemToAnsi(STR0002) Size  500,008 OF oDlg PIXEL FONT oFont
	@aObjSize[1,1]+25	,aObjSize[1,2]+10 SAY   OemToAnsi(STR0003) Size  500,008 OF oDlg PIXEL FONT oFont
	@aObjSize[1,1]+35	,aObjSize[1,2]+10 SAY   OemToAnsi(STR0004) Size  500,008 OF oDlg PIXEL FONT oFont

	bParam := {|| Pergunte("GPM780",.T.) }
	AAdd(aButtons, {"Parametros", {|| bParam }					, "Parametros"	, "Parametros" }  )	//"Parametros"

	bSet15	:= {|o| Iif(ValFilial(MV_PAR01),(nOpca := 1,oDlg:End()),nOpca:=0)}
	bSet24	:= {||(nOpca:=0, oDlg:End())}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15 , bSet24 , Nil , aButtons )  CENTERED
	
//==================================================================================================================
//Caso haja a confirmacao do processo executa o processamento da manutencao do balanco social
//==================================================================================================================
If nOpca == 1                                  
	If !Empty(Mv_Par01)
		cParFilial:=Mv_Par01
	Endif
	If !Empty(Mv_Par02)
		cParAnoBas:=Mv_Par02
	Endif
	If !Empty(Mv_Par03)
		cEmail:=Mv_Par03
	Endif	

	Processa({|lEnd| ManutBS(cParFilial,cParAnoBas,cEmail),STR0131})
Endif
	
Return Nil


Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao   ≥ MANUTBS  ≥ Autor ≥Marcos Kato              ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao≥ Manutencao do Balanco Social - Estrutura Layout Empresa      ≥±±
±±≥         ≥ Tela principal onde contem as informacoes da Empresa         ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function ManutBS(cFilEmp,cAnoEmp,cEmail)             
Local cQryEMP	 :=""
Local cNomEmp1	 := Space(30),cNomEmp2	 := Space(10),cEndEmp1	 := Space(30),cEndEmp2	 := Space(30),cBaiEmp	 := Space(25)
Local cCepEmp 	 := Space(08),cUFEmp	 := Space(02),cTelEmp	 := Space(14),cMunEmp	 := Space(20),cNumPCol	 := 20
Local cFaxEmp	 := Space(14),cEmailEmp	 := Space(25),cAtvEmp1	 := Space(50),cAtvEmp2	 := Space(50),cNatJur	 := Space(25)
Local nVlrAbr	 := 0,nCusPes	 := 0,nAmoExe	 := 0,nProExe	 := 0,nCPFin	 := 0
Local nImpRen	 := 0,nRLiExe	 := 0,n002Jan	 := 0,n031Dez	 := 0,nNumCon	 := 0,nNumAco	 := 0
Local nNumMad	 := 0,nNMAno	 := 0,nOpc		 := 0
Local oNomEmp1,oNomEmp2,oEndEmp1,oEndEmp2,oBaiEmp
Local oCepEmp1,oCepEmp2,oUFEmp,oTelEmp,oMunEmp
Local oFaxEmp,oEmailEmp,oNumPCol,oAtvEmp1,oAtvEmp2
Local oVlrAbr,oCusPes,oAmoExe,oProExe,oCPFin
Local oImpRen,oRLiExe,o002Jan,o031Dez,oNumCon
Local oNumAco,oNumMad,oNatJur,oNMdAno
Private oDlg			
Private aGravEmp	 :={}

DbSelectArea("SM0")
Dbseek(cEmpAnt+cFilEmp)
//====================================================================================================
//Dados da Empresa - SIGAMAT
//====================================================================================================
cNomEmp1:=IIF(EMPTY(SM0->M0_NOMECOM),SM0->M0_NOME,SUBSTR(SM0->M0_NOMECOM,1,30))
cNomEmp2:=IIF(EMPTY(SM0->M0_NOMECOM)," ",SUBSTR(SM0->M0_NOMECOM,31,10))
cEndEmp1:=IIF(EMPTY(SM0->M0_ENDCOB),SUBSTR(SM0->M0_ENDENT,1,30),SUBSTR(SM0->M0_ENDCOB,1,30))
cEndEmp2:=IIF(EMPTY(SM0->M0_ENDCOB),SUBSTR(SM0->M0_ENDENT,31,30),SUBSTR(SM0->M0_ENDCOB,31,30))
cBaiEmp:=IIF(EMPTY(SM0->M0_ENDCOB),SM0->M0_BAIRENT,SM0->M0_BAIRCOB)
cMunEmp:=IIF(EMPTY(SM0->M0_CIDCOB),SM0->M0_CIDENT,SM0->M0_CIDCOB)
cUFEmp :=IIF(EMPTY(SM0->M0_ESTCOB),SM0->M0_ESTENT,SM0->M0_ESTCOB)	
cCepEmp:=IIF(EMPTY(SM0->M0_CEPCOB),SM0->M0_CEPENT,SM0->M0_CEPCOB)
cTelEmp:=SM0->M0_FAX
cFaxEmp:=SM0->M0_TEL    

cAtvEmp1:=Substr(SM0->M0_DSCCNA,1,50)
cAtvEmp2:=Substr(SM0->M0_DSCCNA,50,50)
cNumPCol:=SM0->M0_CGC                 
If !Empty(SM0->M0_CNAE)
	cNatJur:=Posicione("CC3",1,xFilial("CC3")+SM0->M0_CNAE,"CC3_DESC")             
Endif
//==============================================================================================================================================
//==================================Processando dados da Identificacao da Empresa do Balanco Social=============================================                                                                              
//==============================================================================================================================================
cQryEMP:=" SELECT RGN_ITEM,RGN_QTD1,RGN_VLR1,RGN_EMAIL"
cQryEMP+=" FROM "+RetSqlName("RGN")+" RGN "
cQryEMP+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryEMP+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryEMP+=" AND RGN_PASTA = 'E' "
cQryEMP+=" AND D_E_L_E_T_='' "  

cQryEMP := ChangeQuery(cQryEMP)

If Select("TRBEMP")>0
	DbSelectArea("TRBEMP")
	TRBEMP->(DbCloseArea())
Endif
cEmailEmp:=cEmail

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryEMP),"TRBEMP",.F.,.T.)
If TRBEMP->(!Eof())
	cEmailEmp:=TRBEMP->RGN_EMAIL      
	If Empty(cEmailEmp)
		cEmailEmp:=cEmail
	Endif
	Do While TRBEMP->(!Eof())
		If Alltrim(TRBEMP->RGN_ITEM)=="5.1"//N Continente
			nNumCon:=TRBEMP->RGN_QTD1        
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="5.2"//N Acores
			nNumAco:=TRBEMP->RGN_QTD1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="5.3"//N Madeira
			nNumMad:=TRBEMP->RGN_QTD1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="6.1"//Em 2 de Janeiro
			n002Jan:=TRBEMP->RGN_QTD1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="6.2"//Em 31 de Janeiro
			n031Dez:=TRBEMP->RGN_QTD1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="6.3"//Numero Medio durante o Ano
			nNMAno:=TRBEMP->RGN_QTD1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8"  //Valor Acrescentado Bruto
			nVlrAbr:=TRBEMP->RGN_VLR1
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.1"//Custos com o pessoal
			nCusPes:=TRBEMP->RGN_VLR1		
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.2"//Amortizacao Exercicio
			nAmoExe:=TRBEMP->RGN_VLR1		
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.3"//Provisoes do Exercicio
			nProExe:=TRBEMP->RGN_VLR1		
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.4"//custos e perda financeira
			nCPFin:=TRBEMP->RGN_VLR1		
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.5"//Imposto sobre o rendimento
			nImpRen:=TRBEMP->RGN_VLR1		
		Endif
		If Alltrim(TRBEMP->RGN_ITEM)=="8.6"//Resultado liquido do exercicio
			nRLiExe:=TRBEMP->RGN_VLR1		
        Endif

		TRBEMP->(DbSkip())
	End
Endif
//==============================================================================================================================================
//==================================Layout Identificacao da Empresa do Balanco Social===========================================================                                                                              
//==============================================================================================================================================
DEFINE MSDIALOG oDlg TITLE STR0001 FROM 241,213 TO 591,999 PIXEL//"Manutencao BalanÁo Social"

	@  000,001 TO  175,172 LABEL "" PIXEL OF oDlg
	@  005, 005 Say STR0005						 									Size  049,008 PIXEL OF oDlg//Nome
	@  005, 055 MsGet oNomEmp1 Var cNomEmp1	When .T.								Size  113,009 PIXEL OF oDlg
	@  017, 055 MsGet oNomEmp2 Var cNomEmp2	When .T.								Size  113,009 PIXEL OF oDlg
	@  030, 005 Say STR0006					 										Size  049,008 PIXEL OF oDlg//Endereco
	@  030, 055 MsGet oEndEmp1 Var cEndEmp1 When .T.								Size  113,009 PIXEL OF oDlg
	@  042, 055 MsGet oEndEmp2 Var cEndEmp2 When .T.								Size  113,009 PIXEL OF oDlg
	@  055, 005 Say STR0007			 												Size  049,008 PIXEL OF oDlg//Bairro
	@  055, 055 MsGet oBaiEmp Var cBaiEmp 	When .T.								Size  113,009 PIXEL OF oDlg		
	@  067, 005 Say STR0008			 												Size  049,008 PIXEL OF oDlg//Cep		
	@  067, 055 MsGet oCepEmp Var cCepEmp   When .T.								Size  064,009 PIXEL OF oDlg
	@  080, 005 Say STR0009					 										Size  048,008 PIXEL OF oDlg//Estado
	@  080, 055 MsGet oUFEmp Var cUFEmp 	When .T.								Size  064,009 PIXEL OF oDlg
	@  080, 122 Say STR0010 														Size  011,008 PIXEL OF oDlg//Telefone
	@  080, 135 MsGet oTelEmp Var cTelEmp 	When .T.								Size  033,009 PIXEL OF oDlg
	@  092, 005 Say STR0011 														Size  049,008 PIXEL OF oDlg//Municipio
	@  092, 055 MsGet oMunEmp Var cMunEmp 	When .T.								Size  064,009 PIXEL OF oDlg
	@  092, 122 Say STR0012 														Size  012,008 PIXEL OF oDlg//Fax
	@  092, 135 MsGet oFaxEmp Var cFaxEmp 	When .T.								Size  033,009 PIXEL OF oDlg
	@  105, 005 Say STR0013				 											Size  046,008 PIXEL OF oDlg//E-mail
	@  105, 055 MsGet oEmailEmp Var cEmailEmp 										Size  113,009 PIXEL OF oDlg
	@  117, 005 Say STR0014 														Size  069,008 PIXEL OF oDlg//Numero pessoa coletiva
	@  117, 083 MsGet oNumPCol Var cNumPCol  WHEN .T.			 					Size  060,009 PIXEL OF oDlg
	@  130, 005 Say STR0015 														Size  077,008 PIXEL OF oDlg//Atividade principal da empresa
	@  130, 083 MsGet oAtvEmp1 Var cAtvEmp1 When .T.								Size  085,009 PIXEL OF oDlg
	@  142, 055 MsGet oAtvEmp2 Var cAtvEmp2 When .T.								Size  113,009 PIXEL OF oDlg
	
	@  000,173 TO  094,317 LABEL "" PIXEL OF oDlg  
	@  005, 176 Say STR0016			 												Size  086,008 PIXEL OF oDlg//Vlr. Acresc.Bruto (VAB)
	@  005, 266 MsGet oVlrABr Var nVlrAbr Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	@  017, 176 Say STR0017 														Size  075,008 PIXEL OF oDlg//Custos com o pessoal
	@  017, 266 MsGet oCusPes Var nCusPes Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	@  030, 176 Say STR0018 														Size  075,008 PIXEL OF oDlg//Armortizacoes do Exercicio
	@  030, 266 MsGet oAmoExe Var nAmoExe Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	@  042, 176 Say STR0019 														Size  058,008 PIXEL OF oDlg//Provisoes do Exercicios
	@  042, 266 MsGet oProExe Var nProExe Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	@  055, 176 Say STR0020 														Size  069,008 PIXEL OF oDlg//Custos e Perdas Financeiras
	@  055, 266 MsGet oCPFin Var nCPFin   Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	@  067, 176 Say STR0021 														Size  065,008 PIXEL OF oDlg//Imposto sobre Rendimento
	@  067, 266 MsGet oImpRen Var nImpRen Picture "@E 999,999,999.99"			 	Size  047,009 PIXEL OF oDlg
	@  080, 176 Say STR0022 														Size  075,008 PIXEL OF oDlg//Resultado Liquido do Exercicio
	@  080, 266 MsGet oRLiExe Var nRLiExe Picture "@E 999,999,999.99"				Size  047,009 PIXEL OF oDlg
	
	
	@  096,173 TO  152,317 LABEL STR0023 PIXEL OF oDlg//N∞ PESSOAS DE SERVI«OS"     
	@  105, 178 Say STR0024 												Size  040,008 PIXEL OF oDlg//Em 2 de Janeiro
	@  105, 239 MsGet o002Jan Var n002Jan 	Picture "@E 99999999"			Size  050,009 PIXEL OF oDlg
	@  117, 178 Say STR0025 									 			Size  050,008 PIXEL OF oDlg//Em 31 de Dezembro
	@  117, 239 MsGet o031Dez Var n031Dez 	Picture "@E 99999999"			Size  050,009 PIXEL OF oDlg
	@  130, 178 Say STR0026 												Size  059,008 PIXEL OF oDlg//N∞ Medio durante o Ano
	@  130, 239 MsGet oNMAno Var nNMAno 	Picture "@E 99999999"			Size  050,009 PIXEL OF oDlg

	
	@  096, 320 TO  153,392 LABEL STR0027 PIXEL OF oDlg//N∞ ESTABELECIMENTO
	@  105, 322 Say STR0028 												Size  035,008 PIXEL OF oDlg//N∞ Continente
	@  105, 360 MsGet oNumCon Var nNumCon Picture "@E 999999"				Size  018,009 PIXEL OF oDlg
	@  117, 322 Say STR0029									   				Size  039,008 PIXEL OF oDlg//Na R.A. AÁores
	@  117, 360 MsGet oNumAco Var nNumAco Picture "@E 999999"				Size  018,009 PIXEL OF oDlg
	@  130, 321 Say STR0030 												Size  039,008 PIXEL OF oDlg//N∞ R.A Madeira
	@  130, 360 MsGet oNumMad Var nNumMad Picture "@E 999999"				Size  018,009 PIXEL OF oDlg

	@  153, 173 TO  175,305 LABEL STR0031 PIXEL OF oDlg//Natureza Juridica
	@  161, 177 MsGet oNatjur Var cNatJur 											Size  113,009 PIXEL OF oDlg


	@  005, 319 Button STR0032 					Size  073,012 PIXEL OF oDlg Action(BalSocEmp(cFilEmp,cAnoEmp))//Emprego 
	@  020, 319 Button STR0033					Size  073,012 PIXEL OF oDlg Action(BalSocCus(cFilEmp,cAnoEmp))//Custos com Pessoal
	@  035, 319 Button STR0034 					Size  073,012 PIXEL OF oDlg Action(BalSocHS(cFilEmp,cAnoEmp))//Higiene e SeguranÁa
	@  050, 319 Button STR0035 					Size  073,012 PIXEL OF oDlg Action(BalSocFP(cFilEmp,cAnoEmp))//Formacao Profissional
	@  065, 319 Button STR0036					Size  073,012 PIXEL OF oDlg Action(BalSocPSC(cFilEmp,cAnoEmp))//ProteÁ„o Social Complem.
	DEFINE SBUTTON FROM 158, 308 TYPE 1 ACTION (nOpc:=1,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 158, 351 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED 

//==============================================================================================================================================
//==================================Gravacao dos dados Empresa do Balanco Social================================================================                                                                              
//==============================================================================================================================================
If nOpc==1         
	//             Pasta,Item     ,SubItem ,Qtd.Masc.,Qtd.Fem.,Profis.,pnthrs,local,cod.doe,qtd1   ,Qtd2   ,Vlr1    ,Vlr2
	Aadd(aGravEmp,{"E"  ,"5.1"    ," "     ," "    ," "   ," "  ," "    ,nNumCon,0      ,0       ,0})//N Continente
	Aadd(aGravEmp,{"E"  ,"5.2"    ," "     ," "    ," "   ," "  ," "    ,nNumAco,0      ,0       ,0})//N Acores
	Aadd(aGravEmp,{"E"  ,"5.3"    ," "     ," "    ," "   ," "  ," "    ,nNumMad,0      ,0       ,0})//N Madeira
	Aadd(aGravEmp,{"E"  ,"6.1"    ," "     ," "    ," "   ," "  ," "    ,n002Jan,0      ,0       ,0})//Em 2 de Janeiro
	Aadd(aGravEmp,{"E"  ,"6.2"    ," "     ," "    ," "   ," "  ," "    ,n031Dez,0      ,0       ,0})//Em 31 de Janeiro
	Aadd(aGravEmp,{"E"  ,"6.3"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nNMAno  ,0})//Numero Medio durante o Ano
	Aadd(aGravEmp,{"E"  ,"8"      ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nVlrAbr ,0})//Valor Acrescentado Bruto
	Aadd(aGravEmp,{"E"  ,"8.1"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nCusPes ,0})//Custos com o pessoal
	Aadd(aGravEmp,{"E"  ,"8.2"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nCusPes ,0})//Amortizacao Exercicio
	Aadd(aGravEmp,{"E"  ,"8.3"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nProExe ,0})//Provisoes do Exercicio
	Aadd(aGravEmp,{"E"  ,"8.4"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nCPFin  ,0})//custos e perda financeira
	Aadd(aGravEmp,{"E"  ,"8.5"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nImpRen ,0})//Imposto sobre o rendimento
	Aadd(aGravEmp,{"E"  ,"8.6"    ," "     ," "    ," "   ," "  ," "    ,0      ,0      ,nRLiExe ,0})//Resultado liquido do exercicio

	MsgRun(STR0134,STR0140, {||GravBS(aGravEmp,cFilEmp,cAnoEmp,cEmailEmp)})
Endif
Return(.T.)           
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥BalSocEmp()≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Balanco Social-Emprego	                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function BalSocEmp(cFilEmp,cAnoEmp)
Local aPasta	:= {STR0157+"1.1",STR0157+"1.2 a 1.4",STR0157+"1.5 a 1.8",STR0157+"1.9",STR0157+"1.10 a 1.11",STR0157+"1.12 a 1.14",;
STR0157+"1.15 a 1.16",STR0157+"1.17",STR0157+"1.18",STR0157+"1.19"}
Local aListEmp := ARRAY(556,1)
Local aListEmp1 := {}, aListEmp2 := {}, aListEmp3 := {}, aListEmp4:= {}, aListEmp5:= {}, aListEmp6:= {}, aListEmp7:= {}
Local aListEmp8 := {}, aListEmp9 := {}, aListEmp10 := {}, aListEmp11:= {}, aListEmp12:= {}, aListEmp13:= {}, aListEmp14:= {}
Local aListEmp15:= {}, aListEmp16:= {}, aListEmp17 := {}, aListEmp18:= {}, aListEmp19:= {}, aListEmp20:= {}, aListEmp21:= {}
Local aListEmp22:= {}, aListEmp23:= {}, aListEmp24 := {}, aListEmp25:= {}, aListEmp26:= {}, aListEmp27:= {}, aListEmp28:= {}
Local aListEmp29:= {}, aListEmp30:= {}, aListEmp31 := {}, aListEmp32:= {}, aListEmp33:= {}, aListEmp34:= {}, aListEmp35:= {}
Local aListEmp36:= {}, aListEmp37:= {}, aListEmp38 := {}, aListEmp39:= {}, aListEmp40:= {}, aListEmp41:= {}, aListEmp42:= {}
Local aListEmp43:= {}, aListEmp44:= {}, aListEmp45 := {}, aListEmp46:= {}, aListEmp47:= {}, aGravFun  := {}
Local oPasta
Local oListEmp1 , oListEmp2 , oListEmp3 , oListEmp4 , oListEmp5 , oListEmp6 , oListEmp7
Local oListEmp8 , oListEmp9 , oListEmp10, oListEmp11, oListEmp12, oListEmp13, oListEmp14
Local oListEmp15, oListEmp16, oListEmp17, oListEmp18, oListEmp19, oListEmp20, oListEmp21
Local oListEmp22, oListEmp23, oListEmp24, oListEmp25, oListEmp26, oListEmp27, oListEmp28
Local oListEmp29, oListEmp30, oListEmp31, oListEmp32, oListEmp33, oListEmp34, oListEmp35
Local oListEmp36, oListEmp37, oListEmp38, oListEmp39, oListEmp40, oListEmp41, oListEmp42
Local oListEmp43, oListEmp44, oListEmp45, oListEmp46, oListEmp47
Local oNivEtMed , oHNorFix  , oHNorFlex , oHTurno   , oHIrreg   , oHReduz   , oHIsencao, oHOutros 
Local oHMaxAnua, oHEfecTrab
Local cQryFUN:=""           
Local nNivEtMed :=0
Local nHNorFix  :=0 ,nHNorFlex :=0    ,nHTurno:=0       ,nHIrreg:=0      ,nHReduz:=0      ,nHIsencao:=0 ,nHOutros:=0
Local nHMaxAnual:=0 ,nHEfecTrab:=0    ,nPost:=0 		,nPnt:=0         ,nX     :=0 
Local nOPc:=0,nEmp1:=0,nEmp2:=0,nEmp3:=0,nCont:=0, nCnt:=0,nEtaria:=0,nNivAnt:=0,nEstran:=0,nMotSai:=0  ,nTipSai:=0
Local nDirF := 0,nDirM :=0//Dirigente
Local nQSupF:= 0,nQSupM:=0//Quadro Superior
Local nQMedF:= 0,nQMedM:=0//Quadro Medio
Local nQIntF:= 0,nQIntM:=0//Quadro Intermediario
Local nPAQF := 0,nPAQM :=0//Profissionais altamente qualificados e qualificados
Local nPSQF := 0,nPSQM :=0//Profissionais semiqualificados
Local nPNQF := 0,nPNQM :=0//Profissionais nao qualificados
Local nPApF := 0,nPApM :=0//Praticantes\Aprendizes
Private oDlg1                                                                            

For nEmp1:=1 To 556
	aListEmp[nEmp1][1]:=Space(100)
Next        
//Pessoas ao servico em 31 de Dezembro(Reparticao de Efetivos)	
Aadd(aListEmp1,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp1,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp1,{STR0048 ,0,0,0,0,0,0,0,0,0})
//Com contrato permanente(Reparticao de Efetivos)	
Aadd(aListEmp2,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp2,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp2,{STR0048 ,0,0,0,0,0,0,0,0,0})
//Com contrato a termo certo(Reparticao de Efetivos)	
Aadd(aListEmp3,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp3,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp3,{STR0048 ,0,0,0,0,0,0,0,0,0})
//Com contrato a termo incerto(Reparticao de Efetivos)	
Aadd(aListEmp4,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp4,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp4,{STR0048 ,0,0,0,0,0,0,0,0,0})
//Outros(Reparticao de Efetivos)	
Aadd(aListEmp5,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp5,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp5,{STR0048 ,0,0,0,0,0,0,0,0,0})

Aadd(aListEmp6,{STR0046 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp6,{STR0047 ,0,0,0,0,0,0,0,0,0})
Aadd(aListEmp6,{STR0048 ,0,0,0,0,0,0,0,0,0})
//Numero medio de pessoas durante o ano(Reparticao de Efetivos)	
Aadd(aListEmp7,{STR0049,0,0,0})//Ate 15 Anos
Aadd(aListEmp7,{STR0050,0,0,0})//De 16 a 17 Anos
Aadd(aListEmp7,{STR0051,0,0,0})//De 18 a 24 Anos
Aadd(aListEmp7,{STR0052,0,0,0})//De 25 a 29 Anos
Aadd(aListEmp7,{STR0053,0,0,0})//De 30 a 34 Anos
Aadd(aListEmp7,{STR0054,0,0,0})//De 35 a 39 Anos
Aadd(aListEmp7,{STR0055,0,0,0})//De 40 a 44 Anos
Aadd(aListEmp7,{STR0056,0,0,0})//De 45 a 49 Anos
Aadd(aListEmp7,{STR0057,0,0,0})//De 50 a 54 Anos
Aadd(aListEmp7,{STR0058,0,0,0})//De 55 a 59 Anos
Aadd(aListEmp7,{STR0059,0,0,0})//De 60 a 61 Anos
Aadd(aListEmp7,{STR0060,0,0,0})//De 62 a 64 Anos
Aadd(aListEmp7,{STR0061,0,0,0})//De 65 e mais Anos       
	
Aadd(aListEmp8,{STR0062,0,0,0})//Ate 1 Ano
Aadd(aListEmp8,{STR0063,0,0,0})//Mais 1 ate 2 Anos
Aadd(aListEmp8,{STR0064,0,0,0})//Mais 2 ate 5 Anos
Aadd(aListEmp8,{STR0065,0,0,0})//Mais 5 a 10 Anos
Aadd(aListEmp8,{STR0066,0,0,0})//De 10 a 15 Anos
Aadd(aListEmp8,{STR0067,0,0,0})//Mais de 15 Anos
						
Aadd(aListEmp9,{STR0068,0,0,0})//De Paises da Uniao Europeia
Aadd(aListEmp9,{STR0069,0,0,0})//De Paises africanos de lingua oficial portuguesa
Aadd(aListEmp9,{STR0070,0,0,0})//Brasil
Aadd(aListEmp9,{STR0071,0,0,0})//Outros Paises
	
Aadd(aListEmp10,{STR0072,0,0,0})//N∞ de Trabalhadores
	
Aadd(aListEmp11,{STR0073,0,0,0})//inferior ao 1 ciclo do ensino basico
Aadd(aListEmp11,{STR0074,0,0,0})//1∞ ciclo do ensino b·sico
Aadd(aListEmp11,{STR0075,0,0,0})//2∞ ciclo do ensino b·sico
Aadd(aListEmp11,{STR0076,0,0,0})//3∞ ciclo do ensino b·sico
Aadd(aListEmp11,{STR0077,0,0,0})//Ensino Secundario
Aadd(aListEmp11,{STR0078,0,0,0})//Ensino Profissional
Aadd(aListEmp11,{STR0079,0,0,0})//Ensino Supeior Politecnico
Aadd(aListEmp11,{STR0080,0,0,0})//Ensino Supeior universitario
Aadd(aListEmp11,{STR0081,0,0,0})//Outros					

//Contratados a termo certo(Contratados a Termo)		
Aadd(aListEmp12,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp12,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp12,{STR0048 ,0,0,0,0,0,0,0,0})

//Contratados a termo incerto(Contratados a Termo)		
Aadd(aListEmp13,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp13,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp13,{STR0048 ,0,0,0,0,0,0,0,0})

//Contratados a termo que passaram ao quadro permanente(Contratados a Termo)		
Aadd(aListEmp14,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp14,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp14,{STR0048 ,0,0,0,0,0,0,0,0})

//Contratados a termo que transitaram do ano anterior(Contratados a Termo)
Aadd(aListEmp15,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp15,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp15,{STR0048 ,0,0,0,0,0,0,0,0})

//Numero medio anual de contratados a termo(Contratados a Termo)		
Aadd(aListEmp16,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp16,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp16,{STR0048 ,0,0,0,0,0,0,0,0})

//Saida de pessoal com contrato permanente(Movimentos de Saida)		
Aadd(aListEmp17,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp17,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp17,{STR0048 ,0,0,0,0,0,0,0,0})

//Saida de pessoal com contrato a termo(Movimentos de Saida)
Aadd(aListEmp18,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp18,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp18,{STR0048 ,0,0,0,0,0,0,0,0})

//Saida de Outros Trabalhadores(Movimentos de Saida)		
Aadd(aListEmp19,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp19,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp19,{STR0048 ,0,0,0,0,0,0,0,0})


//MOTIVOS DE SAIDA DO PESSOAL COM CONTRATO PERMANENTE
Aadd(aListEmp20,{STR0082 ,0,0,0,0,0,0,0,0,0})//iniciativa do trabalhador
Aadd(aListEmp20,{STR0083 ,0,0,0,0,0,0,0,0,0})//Mutuo acordo
Aadd(aListEmp20,{STR0084 ,0,0,0,0,0,0,0,0,0})//iniciativa da empresa
Aadd(aListEmp20,{STR0085 ,0,0,0,0,0,0,0,0,0})//Despedimento coletivo
Aadd(aListEmp20,{STR0086 ,0,0,0,0,0,0,0,0,0})//Despedimento
Aadd(aListEmp20,{STR0087 ,0,0,0,0,0,0,0,0,0})//Reforma invalidez
Aadd(aListEmp20,{STR0088 ,0,0,0,0,0,0,0,0,0})//Reforma por Velhice
Aadd(aListEmp20,{STR0089 ,0,0,0,0,0,0,0,0,0})//Reforma Antecipada
Aadd(aListEmp20,{STR0090 ,0,0,0,0,0,0,0,0,0})//pre-Reforma		
Aadd(aListEmp20,{STR0091 ,0,0,0,0,0,0,0,0,0})//Falecimento
//MOTIVOS DE SAIDA DO PESSOAL COM CONTRATO A TERMO
Aadd(aListEmp21,{STR0092 ,0,0,0,0,0,0,0,0,0})//Por cessacao do contrato a termo incerto
Aadd(aListEmp21,{STR0093 ,0,0,0,0,0,0,0,0,0})//Por cessacao do contrato a termo incerto
Aadd(aListEmp21,{STR0094 ,0,0,0,0,0,0,0,0,0})//Por antecipacao da cessacao do contrato a termo certo
Aadd(aListEmp21,{STR0095 ,0,0,0,0,0,0,0,0,0})//Por antecipacao da cessacao do contrato a termo Incerto
//OUTROS MOTIVOS DE SAIDA DO PESSOAL COM CONTRATO PERMANENTE OU A TERMO
Aadd(aListEmp22,{STR0096 ,0,0,0,0,0,0,0,0,0})//Situacoes especiais de saida por impedimento prolongado
//Antiguidade(Promocoes)
Aadd(aListEmp24,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp24,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp24,{STR0048 ,0,0,0,0,0,0,0,0})
//Merito(Promocoes)		
Aadd(aListEmp25,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp25,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp25,{STR0048 ,0,0,0,0,0,0,0,0})
//Outras(Promocoes)		
Aadd(aListEmp26,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp26,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp26,{STR0048 ,0,0,0,0,0,0,0,0})
//Total(Promocoes)		
Aadd(aListEmp27,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp27,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp27,{STR0048 ,0,0,0,0,0,0,0,0})
//Numero de Trabalhadores(Reconversoes/Reclassificacoes)		
Aadd(aListEmp28,{STR0046 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp28,{STR0047 ,0,0,0,0,0,0,0,0})
Aadd(aListEmp28,{STR0048 ,0,0,0,0,0,0,0,0})
//Em dias Uteis(Trabalho Suplementar\Horas extraordinarias)    
Aadd(aListEmp30,{STR0046 ,0})
Aadd(aListEmp30,{STR0047 ,0})
Aadd(aListEmp30,{STR0048 ,0})
//Em dia de descanso complementar e feriado(Trabalho Suplementar\Horas extraordinarias)        
Aadd(aListEmp31,{STR0046 ,0})
Aadd(aListEmp31,{STR0047 ,0})
Aadd(aListEmp31,{STR0048 ,0})
//Em dia de descanso obrigatorio(Trabalho Suplementar\Horas extraordinarias)        
Aadd(aListEmp32,{STR0046 ,0})
Aadd(aListEmp32,{STR0047 ,0})
Aadd(aListEmp32,{STR0048 ,0})
//Por acidente de trabalho (Ausencias ao Trabalho)
Aadd(aListEmp33,{STR0046 ,0,0})
Aadd(aListEmp33,{STR0047 ,0,0})
Aadd(aListEmp33,{STR0048 ,0,0})
//Por Doenca(Total)  
Aadd(aListEmp34,{STR0046 ,0,0})
Aadd(aListEmp34,{STR0047 ,0,0})
Aadd(aListEmp34,{STR0048 ,0,0})
//Por Doencas Profissionais 
Aadd(aListEmp35,{STR0046 ,0,0})
Aadd(aListEmp35,{STR0047 ,0,0})
Aadd(aListEmp35,{STR0048 ,0,0})
//Por suspensoes disciplinares   
Aadd(aListEmp36,{STR0046 ,0,0})
Aadd(aListEmp36,{STR0047 ,0,0})
Aadd(aListEmp36,{STR0048 ,0,0})
//Por assistencia inadiavel   
Aadd(aListEmp37,{STR0046 ,0,0})
Aadd(aListEmp37,{STR0047 ,0,0})
Aadd(aListEmp37,{STR0048 ,0,0})
//Por Maternidade/Paternidade    
Aadd(aListEmp38,{STR0046 ,0,0})
Aadd(aListEmp38,{STR0047 ,0,0})
Aadd(aListEmp38,{STR0048 ,0,0})
//Por outras causas  
Aadd(aListEmp39,{STR0046 ,0,0})
Aadd(aListEmp39,{STR0047 ,0,0})
Aadd(aListEmp39,{STR0048 ,0,0})
//Total de Ausencias(Remuneradas e nao remuneradas)
Aadd(aListEmp40,{STR0046 ,0,0})
Aadd(aListEmp40,{STR0047 ,0,0})
Aadd(aListEmp40,{STR0048 ,0,0})
//Por Ausencia Remuneradas				
Aadd(aListEmp41,{STR0046 ,0,0})
Aadd(aListEmp41,{STR0047 ,0,0})
Aadd(aListEmp41,{STR0048 ,0,0})
//Por Ausencia nao Remuneradas
Aadd(aListEmp42,{STR0046 ,0,0})
Aadd(aListEmp42,{STR0047 ,0,0})
Aadd(aListEmp42,{STR0048 ,0,0})
//Por formacao profissional
Aadd(aListEmp43,{STR0046 ,0})
Aadd(aListEmp43,{STR0047 ,0})
Aadd(aListEmp43,{STR0048 ,0})
//Por Reducao legal da Actividade 
Aadd(aListEmp44,{STR0046 ,0})
Aadd(aListEmp44,{STR0047 ,0})
Aadd(aListEmp44,{STR0048 ,0})
//Por desemprego interno
Aadd(aListEmp45,{STR0046 ,0})
Aadd(aListEmp45,{STR0047 ,0})
Aadd(aListEmp45,{STR0048 ,0})
//Por Descanso suplementar 
Aadd(aListEmp46,{STR0046 ,0})
Aadd(aListEmp46,{STR0047 ,0})
Aadd(aListEmp46,{STR0048 ,0})
//Por Greves/paralizacoes
Aadd(aListEmp47,{STR0046 ,0})
Aadd(aListEmp47,{STR0047 ,0})
Aadd(aListEmp47,{STR0048 ,0})
//==============================================================================================================================================
//==================================Processando dados do Emprego do Balanco Social==============================================================                                                                              
//==============================================================================================================================================
cQryFUN:=" SELECT RGN_ITEM,RGN_SUBITE,RGN_DESCR,RGN_PNTHRS,RGN_QTD1,RGN_QTD2,RGN_VLR1,RGN_VLR2"
cQryFUN+=" FROM "+RetSqlName("RGN")+" RGN "
cQryFUN+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryFUN+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryFUN+=" AND RGN_PASTA = 'F' "
cQryFUN+=" AND D_E_L_E_T_='' "  
cQryFUN+=" ORDER BY RGN_ITEM,RGN_SUBITE "

cQryFUN := ChangeQuery(cQryFUN)

If Select("TRBFUN")>0
	DbSelectArea("TRBFUN")
	TRBFUN->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryFUN),"TRBFUN",.F.,.T.)
If TRBFUN->(!Eof())
	Do While TRBFUN->(!Eof())	
		cItem:=Alltrim(TRBFUN->RGN_ITEM)
		Do While TRBFUN->(!Eof()) .And. cItem==Alltrim(TRBFUN->RGN_ITEM)    
			If Alltrim(cItem)=="1.03"//Estrutura Etaria
                nEtaria:=0
				If Alltrim(TRBFUN->RGN_SUBITE)=="0201"//Ate 15 Anos
	                nEtaria:=1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0202"//De 16 a 17 Anos
                	nEtaria:=2				
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0203"//De 18 a 24 Anos
					nEtaria:=3
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0204"//De 25 a 29 Anos
					nEtaria:=4
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0205"//De 30 a 34 Anos
					nEtaria:=5
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0206"//De 35 a 39 Anos
					nEtaria:=6
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0207"//De 40 a 44 Anos
					nEtaria:=7
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0208"//De 45 a 49 Anos
					nEtaria:=8
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0209"//De 50 a 54 Anos
					nEtaria:=9
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0210"//De 55 a 59 Anos
					nEtaria:=10
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0211"//De 60 a 61 Anos
					nEtaria:=11
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0212"//De 62 a 64 Anos
					nEtaria:=12
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0213"//De 65 e mais Anos       
					nEtaria:=13
				Endif
				aListEmp7[nEtaria][2]:=TRBFUN->RGN_QTD1
				aListEmp7[nEtaria][3]:=TRBFUN->RGN_QTD2
				aListEmp7[nEtaria][4]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.04"//Nivel etario medio
			    //-----------------------------------------------------------------------------------------
			    //Nivel Etario Medio                                                                  
			    //-----------------------------------------------------------------------------------------
			   	nNivEtMed:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(cItem)=="1.05"//Nivel de Antiguidade
				nNivAnt:=0
				If Alltrim(TRBFUN->RGN_SUBITE)=="0301"
                	nNivAnt:=1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0302
					nNivAnt:=2//Mais 1 ate 2 Anos
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0303
					nNivAnt:=3//Mais 2 ate 5 Anos
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0304
					nNivAnt:=4//Mais 5 a 10 Anos
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0305
					nNivAnt:=5//De 10 a 15 Anos
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0306
				    nNivAnt:=6//Mais de 15 Anos
			   	Endif     
				aListEmp8[nNivAnt][2]:=TRBFUN->RGN_QTD1
				aListEmp8[nNivAnt][3]:=TRBFUN->RGN_QTD2
				aListEmp8[nNivAnt][4]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.06"//Estrangeiros
				nEstran:=0
				If Alltrim(TRBFUN->RGN_SUBITE)=="0401"
					nEstran:=1//De Paises da Uniao Europeia
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0402
					nEstran:=2//De Paises africanos de lingua oficial portuguesa
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0403
					nEstran:=3//Brasil
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0404
					nEstran:=4//Outros Paises
			   	Endif 
				aListEmp9[nEstran][2]:=TRBFUN->RGN_QTD1
				aListEmp9[nEstran][3]:=TRBFUN->RGN_QTD2
				aListEmp9[nEstran][4]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.07"//Deficiente
				aListEmp10[1][2]:=TRBFUN->RGN_QTD1
				aListEmp10[1][3]:=TRBFUN->RGN_QTD2
				aListEmp10[1][4]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.08"//Grau de Instrucao
				nGraIns:=0
				If Alltrim(TRBFUN->RGN_SUBITE)=="0501"
					nGraIns:=1//inferior ao 1 ciclo do ensino basico
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0502
					nGraIns:=2//1∞ ciclo do ensino b·sico
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0503
					nGraIns:=3//2∞ ciclo do ensino b·sico
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0504
					nGraIns:=4//3∞ ciclo do ensino b·sico
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0505
					nGraIns:=5//Ensino Secundario
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0506
					nGraIns:=6//Ensino Profissional
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0507
					nGraIns:=7//Ensino Supeior Politecnico
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0508
					nGraIns:=8//Ensino Supeior universitario
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0509
					nGraIns:=9//Outros					
				Endif	 
				aListEmp11[nGraIns][2]:=TRBFUN->RGN_QTD1
				aListEmp11[nGraIns][3]:=TRBFUN->RGN_QTD2
				aListEmp11[nGraIns][4]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0101"//Dirigente
				nDirF:=TRBFUN->RGN_QTD2
				nDirM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0102"//Quadro Superior
				nQSupF:=TRBFUN->RGN_QTD2 
				nQSupM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0103"//Quadro medio
				nQMedF:=TRBFUN->RGN_QTD2 
				nQMedM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0104"//Quadro Intermediario
				nQIntF:=RGN_QTD2 
				nQIntM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0105"//Profissionais altamente qualificados e qualificados
				nPAQF:=TRBFUN->RGN_QTD2 
				nPAQM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0106"//Profissionais Semiqualificados
				nPSQF:=TRBFUN->RGN_QTD2 
				nPSQM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0107"//Profissionais nao qualificados
				nPNQF:=TRBFUN->RGN_QTD2 
				nPNQM:=TRBFUN->RGN_QTD1 			
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0108"//Praticantes\Aprendizes
				nPApF:=TRBFUN->RGN_QTD2 
				nPApM:=TRBFUN->RGN_QTD1 			
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0702"//Quadro Superior
				nQSupM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0703"//Quadro medio
				nQMedM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0704"//Quadro Intermediario
				nQIntM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0705"//Profissionais altamente qualificados e qualificados
				nPAQM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0706"//Profissionais Semiqualificados
				nPSQM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0707"//Profissionais nao qualificados
				nPNQM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0708"//Praticantes\Aprendizes
				nPApM:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(cItem)=="1.14"//Posto de trabalho nao ocupado 
				If !Empty(TRBFUN->RGN_DESCR)
					//POSTOS DE TRABALHO NAO OCUPADOS POR DIFICULDADE DE RECRUTAMENTO
					Aadd(aListEmp23,{TRBFUN->RGN_DESCR,TRBFUN->RGN_QTD1,.F.})
  				Endif
			ElseIf Alltrim(cItem)=="1.17.1"//PNT-PERIODO NORMAL DE TRABALHO
				If !Empty(TRBFUN->RGN_PNTHRS)
					//POSTOS DE TRABALHO NAO OCUPADOS POR DIFICULDADE DE RECRUTAMENTO
					Aadd(aListEmp29,{TRBFUN->RGN_PNTHRS,TRBFUN->RGN_QTD1,.F.})
  				Endif
			ElseIf Alltrim(cItem)=="1.17.2"//Tipos de horario predominantes durante o ano 
				If Alltrim(TRBFUN->RGN_SUBITE)=="0001"//Horario Normal Fixo
					nHNorFix:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0002"//Horario Flexivel        
					nHNorFlex:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0003"//Horario de Turno(Fixo e/ou rotativo)
					nHTurno:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0004"//Horario irregular e/ou movel
					nHIrreg:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0005"//Horario reduzido
					nHReduz:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0006"//insencao de horario     
					nHIsencao:=TRBFUN->RGN_QTD1
				ElseIf Alltrim(TRBFUN->RGN_SUBITE)=="0007"//Outros   
					nHOutros:=TRBFUN->RGN_QTD1
				Endif 	
			ElseIf Alltrim(cItem)=="1.17.3"//Potencia Maxima Anual(horas trabalhaveis)            
					nHMaxAnuall:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(cItem)=="1.17.4"//Total de Horas Efectivamente Trabalhadas
					nHEfecTrab:=TRBFUN->RGN_QTD1
			ElseIf Alltrim(cItem)=="1.17.5.1"//Em Dias uteis
				aListEmp30[1][2]:=TRBFUN->RGN_QTD1
				aListEmp30[2][2]:=TRBFUN->RGN_QTD2
				aListEmp30[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.17.5.2"//Em dia de descanso complementar e feriado
				aListEmp31[1][2]:=TRBFUN->RGN_QTD1
				aListEmp31[2][2]:=TRBFUN->RGN_QTD2
				aListEmp31[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.17.5.3"//Em dia de descanso obrigatorio 
				aListEmp32[1][2]:=TRBFUN->RGN_QTD1
				aListEmp32[2][2]:=TRBFUN->RGN_QTD2
				aListEmp32[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.18.1"//Por acidente de trabalho (Ausencias ao Trabalho)
				aListEmp33[1][2]:=TRBFUN->RGN_QTD1
				aListEmp33[1][3]:=TRBFUN->RGN_VLR1
				aListEmp33[2][2]:=TRBFUN->RGN_QTD2
				aListEmp33[2][3]:=TRBFUN->RGN_VLR2
				aListEmp33[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp33[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.2"//Por Doenca(Total)  
				aListEmp34[1][2]:=TRBFUN->RGN_QTD1
				aListEmp34[1][3]:=TRBFUN->RGN_VLR1
				aListEmp34[2][2]:=TRBFUN->RGN_QTD2
				aListEmp34[2][3]:=TRBFUN->RGN_VLR2
				aListEmp34[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp34[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.2.1"//Por Doencas Profissionais 
				aListEmp35[1][2]:=TRBFUN->RGN_QTD1
				aListEmp35[1][3]:=TRBFUN->RGN_VLR1
				aListEmp35[2][2]:=TRBFUN->RGN_QTD2
				aListEmp35[2][3]:=TRBFUN->RGN_VLR2
				aListEmp35[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp35[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.3"//Por suspensoes disciplinares   
				aListEmp36[1][2]:=TRBFUN->RGN_QTD1
				aListEmp36[1][3]:=TRBFUN->RGN_VLR1
				aListEmp36[2][2]:=TRBFUN->RGN_QTD2
				aListEmp36[2][3]:=TRBFUN->RGN_VLR2
				aListEmp36[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp36[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.4"//Por assistencia inadiavel   
				aListEmp37[1][2]:=TRBFUN->RGN_QTD1
				aListEmp37[1][3]:=TRBFUN->RGN_VLR1
				aListEmp37[2][2]:=TRBFUN->RGN_QTD2
				aListEmp37[2][3]:=TRBFUN->RGN_VLR2
				aListEmp37[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp37[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.5"//Por Maternidade/Paternidade    
				aListEmp38[1][2]:=TRBFUN->RGN_QTD1
				aListEmp38[1][3]:=TRBFUN->RGN_VLR1
				aListEmp38[2][2]:=TRBFUN->RGN_QTD2
				aListEmp38[2][3]:=TRBFUN->RGN_VLR2
				aListEmp38[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp38[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.6"//Por outras causas  
				aListEmp39[1][2]:=TRBFUN->RGN_QTD1
				aListEmp39[1][3]:=TRBFUN->RGN_VLR1
				aListEmp39[2][2]:=TRBFUN->RGN_QTD2
				aListEmp39[2][3]:=TRBFUN->RGN_VLR2
				aListEmp39[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp39[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.7"//Total de Ausencias(Remuneradas e nao remuneradas)
				aListEmp40[1][2]:=TRBFUN->RGN_QTD1
				aListEmp40[1][3]:=TRBFUN->RGN_VLR1
				aListEmp40[2][2]:=TRBFUN->RGN_QTD2
				aListEmp40[2][3]:=TRBFUN->RGN_VLR2
				aListEmp40[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp40[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.7.1"//Por Ausencia Remuneradas				
				aListEmp41[1][2]:=TRBFUN->RGN_QTD1
				aListEmp41[1][3]:=TRBFUN->RGN_VLR1
				aListEmp41[2][2]:=TRBFUN->RGN_QTD2
				aListEmp41[2][3]:=TRBFUN->RGN_VLR2
				aListEmp41[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp41[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.18.7.2"//Por Ausencia nao Remuneradas
				aListEmp42[1][2]:=TRBFUN->RGN_QTD1
				aListEmp42[1][3]:=TRBFUN->RGN_VLR1
				aListEmp42[2][2]:=TRBFUN->RGN_QTD2
				aListEmp42[2][3]:=TRBFUN->RGN_VLR2
				aListEmp42[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
				aListEmp42[3][3]:=TRBFUN->RGN_VLR1+TRBFUN->RGN_VLR2
			ElseIf Alltrim(cItem)=="1.19.1"//Por formacao profissional
				aListEmp43[1][2]:=TRBFUN->RGN_QTD1
				aListEmp43[2][2]:=TRBFUN->RGN_QTD2
				aListEmp43[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.19.2"//Por reducao legal da atividade
				aListEmp44[1][2]:=TRBFUN->RGN_QTD1
				aListEmp44[2][2]:=TRBFUN->RGN_QTD2
				aListEmp44[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.19.3"//Por desemprego interno
				aListEmp45[1][2]:=TRBFUN->RGN_QTD1
				aListEmp45[2][2]:=TRBFUN->RGN_QTD2
				aListEmp45[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.19.4"//Por Descanso suplementar 
				aListEmp46[1][2]:=TRBFUN->RGN_QTD1
				aListEmp46[2][2]:=TRBFUN->RGN_QTD2
				aListEmp46[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			ElseIf Alltrim(cItem)=="1.19.5"//Por Greves/paralizacoes
				aListEmp47[1][2]:=TRBFUN->RGN_QTD1
				aListEmp47[2][2]:=TRBFUN->RGN_QTD2
				aListEmp47[3][2]:=TRBFUN->RGN_QTD1+TRBFUN->RGN_QTD2
			Endif
			TRBFUN->(DbSkip())
		End 
		If Alltrim(cItem)=="1.01"       
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp1:={}
			Aadd(aListEmp1,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp1,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp1,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 		
		ElseIf Alltrim(cItem)=="1.01.1"		
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp2:={}
			Aadd(aListEmp2,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp2,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp2,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 
		ElseIf Alltrim(cItem)=="1.01.2"                                                                                                                  
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp3:={}
			Aadd(aListEmp3,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp3,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp3,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 
		ElseIf Alltrim(cItem)=="1.01.3"		
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp4:={}
			Aadd(aListEmp4,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp4,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp4,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 		
		ElseIf Alltrim(cItem)=="1.01.4"				
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp5:={}
			Aadd(aListEmp5,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp5,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp5,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 		
		ElseIf Alltrim(cItem)=="1.02"//Numero medio de pessoas durante o ano(Reparticao de Efetivos)		
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp6:={}
			Aadd(aListEmp6,{STR0046 ,nDirM,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp6,{STR0047 ,nDirF,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp6,{STR0048 ,nDirM+nDirF,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 
		ElseIf Alltrim(cItem)=="1.09.1"//Contratados a termo certo(Contratados a Termo)
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp12:={}			
			Aadd(aListEmp12,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp12,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp12,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.09.2"//Contratados a termo incerto(Contratados a Termo)		
			nTotM:=nDirM+nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nDirF+nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp13:={}			
			Aadd(aListEmp13,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp13,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp13,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.09.3"//Contratados a termo que passaram ao quadro permanente(Contratados a Termo)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp14:={}			
			Aadd(aListEmp14,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp14,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp14,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})			
		ElseIf Alltrim(cItem)=="1.09.4"//Contratados a termo que transitaram do ano anterior(Contratados a Termo)
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp15:={}			
			Aadd(aListEmp15,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp15,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp15,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.09.5"//Numero medio anual de contratados a termo(Contratados a Termo)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp16:={}
			Aadd(aListEmp16,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp16,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp16,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.10.1"//Saida de pessoal com contrato permanente(Movimentos de Saida)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp17:={}			
			Aadd(aListEmp17,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp17,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp17,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})			
		ElseIf Alltrim(cItem)=="1.10.2"//Saida de pessoal com contrato a termo(Movimentos de Saida)
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp18:={}			
			Aadd(aListEmp18,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp18,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp18,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.10.3"//Saida de Outros Trabalhadores(Movimentos de Saida)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp19:={}
			Aadd(aListEmp19,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp19,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp19,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.11.01"//iniciativa do trabalhador
			nMotsai:=1
			nTipMot:=1
		ElseIf Alltrim(cItem)=="1.11.02"//Mutuo Acordo		
			nMotsai:=2
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.03"//iniciativa da empresa
			nMotsai:=3
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.04"//Despedimento coletivo
			nMotsai:=4
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.05"//Despedimento
			nMotsai:=5
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.06"//Reforma invalidez
			nMotsai:=6
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.07"//Reforma por Velhice
			nMotsai:=7
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.08"//Reforma Antecipada
			nMotsai:=8
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.09"//pre-Reforma		
			nMotsai:=9
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.11.10"//Falecimento
			nMotsai:=10
			nTipMot:=1			
		ElseIf Alltrim(cItem)=="1.12.01"//Por cessacao do contrato a termo incerto
			nMotsai:=1
			nTipMot:=2			
		ElseIf Alltrim(cItem)=="1.12.02"//Por cessacao do contrato a termo incerto
			nMotsai:=2
			nTipMot:=2			
		ElseIf Alltrim(cItem)=="1.12.03"//Por antecipacao da cessacao do contrato a termo certo
			nMotsai:=3
			nTipMot:=2			
		ElseIf Alltrim(cItem)=="1.12.04"//Por antecipacao da cessacao do contrato a termo Incerto
			nMotsai:=4
			nTipMot:=2			
		ElseIf Alltrim(cItem)=="1.13"//Situacoes especiais de saida por impedimento prolongado
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			aListEmp22[1][2]:=nQSupM
			aListEmp22[1][3]:=nQMedM
			aListEmp22[1][4]:=nQIntM	
			aListEmp22[1][5]:=nPAQM	
			aListEmp22[1][6]:=nPSQM
			aListEmp22[1][7]:=nPNQM	
			aListEmp22[1][8]:=nPApM
			aListEmp22[1][9]:=nTotM																		
		ElseIf Alltrim(cItem)=="1.15.1"//Antiguidade(Promocoes)				
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp24:={}
			Aadd(aListEmp24,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp24,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp24,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})			
		ElseIf Alltrim(cItem)=="1.15.2"//Merito(Promocoes)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp25:={}			
			Aadd(aListEmp25,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp25,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp25,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})
		ElseIf Alltrim(cItem)=="1.15.3"//Outras(Promocoes)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp26:={}
			Aadd(aListEmp26,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp26,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp26,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 
		ElseIf Alltrim(cItem)=="1.15.4"//Total(Promocoes)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp27:={}
			Aadd(aListEmp27,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp27,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp27,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF}) 
		ElseIf Alltrim(cItem)=="1.16"//Numero de Trabalhadores(Reconversoes/Reclassificacoes)		
			nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
			nTotF:=nQSupF+nQMedM+nQIntF+nPAQF+nPSQF+nPNQF+nPApF
			aListEmp28:={}
			Aadd(aListEmp28,{STR0046 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})
			Aadd(aListEmp28,{STR0047 ,nQSupF,nQMedF,nQIntF,nPAQF,nPSQF,nPNQF,nPApF,nTotF})
			Aadd(aListEmp28,{STR0048 ,nQSupM+nQSupF,nQMedM+nQMedF,nQIntM+nQIntF,nPAQM+nPAQF,nPSQM+nPSQF,nPNQM+nPNQF,nPApM+nPApF,nTotM+nTotF})			
		Endif       
		//Motivo de saida do pessoal com contrato permanente
        If nMotSai>0
	        nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
        	If nTipMot==1//Contrato Permanente 
				aListEmp20[nMotSAi][2]:=nQSupM
				aListEmp20[nMotSAi][3]:=nQMedM
				aListEmp20[nMotSAi][4]:=nQIntM	
				aListEmp20[nMotSAi][5]:=nPAQM	
				aListEmp20[nMotSAi][6]:=nPSQM
				aListEmp20[nMotSAi][7]:=nPNQM	
				aListEmp20[nMotSAi][8]:=nPApM
				aListEmp20[nMotSAi][9]:=nTotM																		
			Else//Contrato a Termo
				aListEmp21[nMotSAi][2]:=nQSupM
				aListEmp21[nMotSAi][3]:=nQMedM
				aListEmp21[nMotSAi][4]:=nQIntM	
				aListEmp21[nMotSAi][5]:=nPAQM	
				aListEmp21[nMotSAi][6]:=nPSQM
				aListEmp21[nMotSAi][7]:=nPNQM	
				aListEmp21[nMotSAi][8]:=nPApM
				aListEmp21[nMotSAi][9]:=nTotM																					
			Endif
			nTipMot:=0	
			nMotSai:=0
        Endif
		nDirM:=0
		nQSupM:=0
		nQMedM:=0
		nQIntM:=0
		nPAQM:=0
		nPSQM:=0
		nPNQM:=0
		nPApM:=0
		nTotM:=0
		nDirF:=0
		nQSupF:=0
		nQMedM:=0
		nQIntF:=0
		nPAQF:=0
		nPSQF:=0
		nPNQF:=0
		nPApF:=0
		nTotF:=0
	End
Endif	                             
//Total(motivos de saidas de pessoal com contrato permanente)		
For nCont:=1 To 10
	nQSupM+=aListEmp20[nCont][2]
	nQMedM+=aListEmp20[nCont][3]
	nQIntM+=aListEmp20[nCont][4]
	nPAQM +=aListEmp20[nCont][5]
	nPSQM +=aListEmp20[nCont][6]
	nPNQM +=aListEmp20[nCont][7]
	nPApM +=aListEmp20[nCont][8]
Next
//Total(motivos de saidas de pessoal com contrato a termo)		
nQSupM:=aListEmp21[1][2]+aListEmp21[2][2]+aListEmp21[3][2]+aListEmp21[4][2]
nQMedM:=aListEmp21[1][3]+aListEmp21[2][3]+aListEmp21[3][3]+aListEmp21[4][3]
nQIntM:=aListEmp21[1][4]+aListEmp21[2][4]+aListEmp21[3][4]+aListEmp21[4][4]
nPAQM :=aListEmp21[1][5]+aListEmp21[2][5]+aListEmp21[3][5]+aListEmp21[4][5]
nPSQM :=aListEmp21[1][6]+aListEmp21[2][6]+aListEmp21[3][6]+aListEmp21[4][6]
nPNQM :=aListEmp21[1][7]+aListEmp21[2][7]+aListEmp21[3][7]+aListEmp21[4][7]
nPApM :=aListEmp21[1][8]+aListEmp21[2][8]+aListEmp21[3][8]+aListEmp21[4][8]
nTotM:=nQSupM+nQMedM+nQIntM+nPAQM+nPSQM+nPNQM+nPApM
Aadd(aListEmp21,{STR0048 ,nQSupM,nQMedM,nQIntM,nPAQM,nPSQM,nPNQM,nPApM,nTotM})

If Len(aListEmp24)==0
	Aadd(aListEmp24,{STR0046 ,0,0,0,0,0,0,0,0})
	Aadd(aListEmp24,{STR0047 ,0,0,0,0,0,0,0,0})
Endif
If Len(aListEmp25)==0
	Aadd(aListEmp25,{STR0046 ,0,0,0,0,0,0,0,0})
	Aadd(aListEmp25,{STR0047 ,0,0,0,0,0,0,0,0})
Endif
If Len(aListEmp26)==0
	Aadd(aListEmp26,{STR0046 ,0,0,0,0,0,0,0,0})
	Aadd(aListEmp26,{STR0047 ,0,0,0,0,0,0,0,0})
Endif

nQSupM:=aListEmp24[1][2]+aListEmp25[1][2]+aListEmp26[1][2]
nQMedM:=aListEmp24[1][3]+aListEmp25[1][3]+aListEmp26[1][3]
nQIntM:=aListEmp24[1][4]+aListEmp25[1][4]+aListEmp26[1][4]
nPAQM :=aListEmp24[1][5]+aListEmp25[1][5]+aListEmp26[1][5]
nPSQM :=aListEmp24[1][6]+aListEmp25[1][6]+aListEmp26[1][6]
nPNQM :=aListEmp24[1][7]+aListEmp25[1][7]+aListEmp26[1][7]
nPApM :=aListEmp24[1][8]+aListEmp25[1][8]+aListEmp26[1][8]
nQSupF:=aListEmp24[2][2]+aListEmp25[2][2]+aListEmp26[2][2]
nQMedF:=aListEmp24[2][3]+aListEmp25[2][3]+aListEmp26[2][3]
nQIntF:=aListEmp24[2][4]+aListEmp25[2][4]+aListEmp26[2][4]
nPAQF :=aListEmp24[2][5]+aListEmp25[2][5]+aListEmp26[2][5]
nPSQF :=aListEmp24[2][6]+aListEmp25[2][6]+aListEmp26[2][6]
nPNQF :=aListEmp24[2][7]+aListEmp25[2][7]+aListEmp26[2][7]
nPApF :=aListEmp24[2][8]+aListEmp25[2][8]+aListEmp26[2][8]


//==============================================================================================================================================
//==================================Layout do Emprego do Balanco Social===========================================================                                                                              
//==============================================================================================================================================
DEFINE MSDIALOG oDlg1 TITLE STR0032 FROM 178,181 TO 800,967 PIXEL//Emprego
	oPasta	:= TFolder():New(000,000,aPasta,{},oDlg1,,,,.T.,.F.,392,296,)
    
	//========================================================================================================
	//Emprego - Parte 1
	//========================================================================================================	
	@ 005,005 TO  280,380 LABEL STR0106 PIXEL OF oPasta:aDialogs[1]//Reparticao de Efetivos
	@ 015,010 TO  065,375 LABEL ""      PIXEL OF oPasta:aDialogs[1]
	//========================================================================================================
	@ 030,020 Say STR0107 											Size  060,009 PIXEL OF oPasta:aDialogs[1]//Pessoas ao
	@ 040,020 Say STR0108 											Size  060,009 PIXEL OF oPasta:aDialogs[1]//Servico em:
	@ 050,020 Say STR0109 											Size  060,009 PIXEL OF oPasta:aDialogs[1]//31 de Dezembro
	
	@ 020,070 ListBox oListEmp1 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 ;
	Of oPasta:aDialogs[1] Pixel ;
    ON DBLCLICK(EditTel("1",aListEmp1,oListEmp1,STR0106,STR0107+STR0108+STR0109,.F.),oListEmp1:Refresh() )//Reparticao de efetivos#Pessoas ao#Servico em:#31 de Dezembro
	oListEmp1:SetArray(aListEmp1)
    oListEmp1:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp1:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListEmp1:bLine := {|| {;   
	aListEmp1[oListEmp1:nAT,01],;
	aListEmp1[oListEmp1:nAT,02],;
	aListEmp1[oListEmp1:nAT,03],;
	aListEmp1[oListEmp1:nAT,04],;
	aListEmp1[oListEmp1:nAT,05],; 
	aListEmp1[oListEmp1:nAT,06],;
	aListEmp1[oListEmp1:nAT,07],;
	aListEmp1[oListEmp1:nAT,08],;						
	aListEmp1[oListEmp1:nAT,09],;
	aListEmp1[oListEmp1:nAT,10]}}   
	//========================================================================================================	
	@ 085,020 Say STR0110											Size  060,009 PIXEL OF oPasta:aDialogs[1]//Com Contrato
	@ 095,020 Say STR0111	 										Size  060,009 PIXEL OF oPasta:aDialogs[1]//Permanente

	@ 070,070 ListBox oListEmp2 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[1] Pixel;
    ON DBLCLICK(EditTel("1",aListEmp2,oListEmp2,STR0106,STR0110+STR0111,.F.),oListEmp2:Refresh() )//Reparticao de Efetivos#Com Contrato#Permanente
	oListEmp2:SetArray(aListEmp2)
    oListEmp2:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp2:LVscroll:=.F.//Desabilita o scroll Vertical 
	// Carrege aqui sua array da Listbox

//    oListEmp1:bLDblClick := {|| EditTaxa(oLbx,aInfPrj,cPict) } // Permite a edicao.
	oListEmp2:bLine := {|| {;
	aListEmp2[oListEmp2:nAT,01],;
	aListEmp2[oListEmp2:nAT,02],;
	aListEmp2[oListEmp2:nAT,03],;
	aListEmp2[oListEmp2:nAT,04],;
	aListEmp2[oListEmp2:nAT,05],; 
	aListEmp2[oListEmp2:nAT,06],;
	aListEmp2[oListEmp2:nAT,07],;
	aListEmp2[oListEmp2:nAT,08],;						
	aListEmp2[oListEmp2:nAT,09],;
	aListEmp2[oListEmp2:nAT,10]}}
	//========================================================================================================
	@ 135,020 Say STR0110 											Size  060,009 PIXEL OF oPasta:aDialogs[1]//Com Contrato
	@ 145,020 Say STR0112 											Size  060,009 PIXEL OF oPasta:aDialogs[1]//a Termo Certo

	@ 120,070 ListBox oListEmp3 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[1] Pixel;
    ON DBLCLICK(EditTel("1",aListEmp3,oListEmp3,STR0106,STR0110+STR0112,.F.),oListEmp3:Refresh() )//#Reparticao de Efetivos#Com Contrato#a Termo Certo
	oListEmp3:SetArray(aListEmp3)
    oListEmp3:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp3:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListEmp3:SetArray(aListEmp3)
	oListEmp3:bLine := {|| {;
	aListEmp3[oListEmp3:nAT,01],;
	aListEmp3[oListEmp3:nAT,02],;
	aListEmp3[oListEmp3:nAT,03],;
	aListEmp3[oListEmp3:nAT,04],;
	aListEmp3[oListEmp3:nAT,05],; 
	aListEmp3[oListEmp3:nAT,06],;
	aListEmp3[oListEmp3:nAT,07],;
	aListEmp3[oListEmp3:nAT,08],;						
	aListEmp3[oListEmp3:nAT,09],;
	aListEmp3[oListEmp3:nAT,10]}}
	
	//========================================================================================================
	@ 185,020 Say STR0110 											Size  060,009 PIXEL OF oPasta:aDialogs[1]
	@ 195,020 Say STR0113											Size  060,009 PIXEL OF oPasta:aDialogs[1]

	@ 170,070 ListBox oListEmp4 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[1] Pixel;
    ON DBLCLICK(EditTel("1",aListEmp4,oListEmp4,STR0106,STR0110+STR0113,.F.),oListEmp4:Refresh() )//Reparticao de Efetivos#Com contrato#a Termo Incerto
	oListEmp4:SetArray(aListEmp4)
    oListEmp4:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp4:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListEmp4:bLine := {|| {;
	aListEmp4[oListEmp4:nAT,01],;
	aListEmp4[oListEmp4:nAT,02],;
	aListEmp4[oListEmp4:nAT,03],;
	aListEmp4[oListEmp4:nAT,04],;
	aListEmp4[oListEmp4:nAT,05],; 
	aListEmp4[oListEmp4:nAT,06],;
	aListEmp4[oListEmp4:nAT,07],;
	aListEmp4[oListEmp4:nAT,08],;						
	aListEmp4[oListEmp4:nAT,09],;
	aListEmp4[oListEmp4:nAT,10]}}
	//========================================================================================================
	@ 240,020 Say STR0081											Size  060,009 PIXEL OF oPasta:aDialogs[1]//Outros

	@ 220,070 ListBox oListEmp5 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[1] Pixel;
    ON DBLCLICK(EditTel("1",aListEmp5,oListEmp5,STR0106,STR0081,.F.),oListEmp5:Refresh() )//Reparticao de Efetivos#Outros

	oListEmp5:SetArray(aListEmp5)
    oListEmp5:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp5:LVscroll:=.F.//Desabilita o scroll Vertical 

//    oListEmp1:bLDblClick := {|| EditTaxa(oLbx,aInfPrj,cPict) } // Permite a edicao.
	oListEmp5:bLine := {|| {;
	aListEmp5[oListEmp5:nAT,01],;
	aListEmp5[oListEmp5:nAT,02],;
	aListEmp5[oListEmp5:nAT,03],;
	aListEmp5[oListEmp5:nAT,04],;
	aListEmp5[oListEmp5:nAT,05],; 
	aListEmp5[oListEmp5:nAT,06],;
	aListEmp5[oListEmp5:nAT,07],;
	aListEmp5[oListEmp5:nAT,08],;						
	aListEmp5[oListEmp5:nAT,09],;
	aListEmp5[oListEmp5:nAT,10]}}
	
	//========================================================================================================
	//Emprego - Parte 2
	//========================================================================================================	
	@ 005,005 TO  060,380 LABEL "" PIXEL OF oPasta:aDialogs[2]

	@ 025,010 Say STR0115											Size  060,009 PIXEL OF oPasta:aDialogs[2]//N∞ Medio
	@ 035,010 Say STR0117 											Size  060,009 PIXEL OF oPasta:aDialogs[2]//de Pessoas 
	@ 045,010 Say STR0118 											Size  060,009 PIXEL OF oPasta:aDialogs[2]//durante o Ano 


	@ 015,070 ListBox oListEmp6 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Dirigentes#Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[2] Pixel;
    ON DBLCLICK(EditTel("1",aListEmp6,oListEmp6,STR0106,STR0115+STR0117+STR0118,.F.),oListEmp6:Refresh() )//Reparticao de Efetivos#N∞ Medio#de Pessoas#durante o Ano 
	oListEmp6:SetArray(aListEmp6)
    oListEmp6:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp6:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp6:bLine := {|| {;
	aListEmp6[oListEmp6:nAT,01],;
	aListEmp6[oListEmp6:nAT,02],;
	aListEmp6[oListEmp6:nAT,03],;
	aListEmp6[oListEmp6:nAT,04],;
	aListEmp6[oListEmp6:nAT,05],; 
	aListEmp6[oListEmp6:nAT,06],;
	aListEmp6[oListEmp6:nAT,07],;
	aListEmp6[oListEmp6:nAT,08],;						
	aListEmp6[oListEmp6:nAT,09],;
	aListEmp6[oListEmp6:nAT,10]}}
	//========================================================================================================	

	@ 065,005 TO  220,380 LABEL STR0129+STR0128 PIXEL OF oPasta:aDialogs[2]//"Estrutura Etaria do Pessoal da Empresa "#"em 31 de Dezembro "
	@ 080,010 ListBox oListEmp7 Fields ;
	HEADER STR0120,STR0046,STR0047,STR0048," ";//Idade#Homem#Mulher#Total
	COLSIZES 60,20,20,20,20 SIZE 300,130 Of oPasta:aDialogs[2] Pixel;
	On DBLCLICK (EditCell(aListEmp7,oListEmp7,.F.,.T.,4,.F.),oListEmp7:Refresh())	
	oListEmp7:SetArray(aListEmp7)
    oListEmp7:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp7:LVscroll:=.T.//Desabilita o scroll Vertical 

	oListEmp7:bLine := {|| {;
	aListEmp7[oListEmp7:nAT,01],;
	aListEmp7[oListEmp7:nAT,02],;
	aListEmp7[oListEmp7:nAT,03],;
	aListEmp7[oListEmp7:nAT,04]}}
	//========================================================================================================
	@ 225,005 TO  260,380 LABEL "" PIXEL OF oPasta:aDialogs[2]
	@ 240,010 Say STR0119+STR0116 										    Size  060,009 PIXEL OF oPasta:aDialogs[2]//Nivel Etario#do Pessoal 
	@ 240,135 MsGet oNivEtMed Var nNivEtMed	Picture "@E 99.99" 				Size  033,009 PIXEL OF oPasta:aDialogs[2]

	//========================================================================================================
	//Emprego - Parte 3
	//========================================================================================================	
	@ 005,005 TO  090,380 LABEL STR0127+STR0116+STR0128 PIXEL OF oPasta:aDialogs[3]//Nivel Antiguidade#do Pessoal#em 31 de dezembro
	@ 015,010 ListBox oListEmp8 Fields ;
	HEADER STR0127,STR0046,STR0047,STR0048," ";//Nivel de Antiguidade#Homem#Mulher#Total
	COLSIZES 60,20,20,20,20 SIZE 300,070 Of oPasta:aDialogs[3] Pixel;
	On DBLCLICK (EditCell(aListEmp8,oListEmp8,.F.,.T.,4,.F.),oListEmp8:Refresh())
	oListEmp8:SetArray(aListEmp8)
    oListEmp8:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp8:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp8:bLine := {|| {;
	aListEmp8[oListEmp8:nAT,01],;
	aListEmp8[oListEmp8:nAT,02],;
	aListEmp8[oListEmp8:nAT,03],;
	aListEmp8[oListEmp8:nAT,04]}}

	@ 095,005 TO  160,380 LABEL STR0121+STR0122 PIXEL OF oPasta:aDialogs[3]//Trabalhadores#Estrangeiros
	@ 105,010 ListBox oListEmp9 Fields ;
	HEADER STR0122,STR0046,STR0047,STR0048," ";//Estrangeiros#Homem#Mulher#Total
	COLSIZES 60,20,20,20,20 SIZE 300,050 Of oPasta:aDialogs[3] Pixel;
	On DBLCLICK (EditCell(aListEmp9,oListEmp9,.F.,.T.,4,.F.),oListEmp9:Refresh())
	oListEmp9:SetArray(aListEmp9)
    oListEmp9:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp9:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp9:bLine := {|| {;
	aListEmp9[oListEmp9:nAT,01],;
	aListEmp9[oListEmp9:nAT,02],;
	aListEmp9[oListEmp9:nAT,03],;
	aListEmp9[oListEmp9:nAT,04]}}  
	
	//Trabalhadores Deficientes
	@ 165,005 TO  200,380 LABEL STR0121+STR0123 PIXEL OF oPasta:aDialogs[3]
	@ 175,010 ListBox oListEmp10 Fields ;
	HEADER STR0123,STR0046,STR0047,STR0048," ";//Deficientes#Homem#Mulher#Total
	COLSIZES 60,20,20,20,20 SIZE 300,020 Of oPasta:aDialogs[3] Pixel;
	On DBLCLICK (EditCell(aListEmp10,oListEmp10,.F.,.T.,4,.F.),oListEmp10:Refresh())	
	oListEmp10:SetArray(aListEmp10)
    oListEmp10:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp10:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp10:bLine := {|| {;
	aListEmp10[oListEmp10:nAT,01],;
	aListEmp10[oListEmp10:nAT,02],;
	aListEmp10[oListEmp10:nAT,03],;
	aListEmp10[oListEmp10:nAT,04]}}  
	
    //-----------------------------------------------------------------------------------------	
    //Estrutura de Niveis de Habilitacao do pessoal ao servico em 31 de Dezembro                
    //-----------------------------------------------------------------------------------------    
	@ 210,005 TO  280,380 LABEL STR0141+STR0128 PIXEL OF oPasta:aDialogs[3]//Estrutura de Niveis de Habilitacao#em 31 de Dezembro
	@ 225,010 ListBox oListEmp11 Fields ;
	HEADER STR0142,STR0046,STR0047,STR0048," ";//Niveis#homem#mulher#Total
	COLSIZES 60,20,20,20,20 SIZE 300,050 Of oPasta:aDialogs[3] Pixel;
	On DBLCLICK (EditCell(aListEmp11,oListEmp11,.F.,.T.,4,.F.),oListEmp11:Refresh())
	oListEmp11:SetArray(aListEmp11)
    oListEmp11:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp11:LVscroll:=.T.//Habilita o scroll Vertical 
	oListEmp11:bLine := {|| {;
	aListEmp11[oListEmp11:nAT,01],;
	aListEmp11[oListEmp11:nAT,02],;
	aListEmp11[oListEmp11:nAT,03],;
	aListEmp11[oListEmp11:nAT,04]}}  
	//========================================================================================================
	//Emprego - Parte 4
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
    //Contratos a Termo(durante o ano)                                                                  
    //-----------------------------------------------------------------------------------------
	@ 005,005 TO  280,380 LABEL STR0149+STR0154+STR0143 PIXEL OF oPasta:aDialogs[4]//Contratados#a termo#(Durante o Ano)
   
	//========================================================================================================
	@ 035,010 Say STR0149 											Size  060,009 PIXEL OF oPasta:aDialogs[4]//Contratados
	@ 045,010 Say STR0112		 									Size  060,009 PIXEL OF oPasta:aDialogs[4]//a Termo Certo


	@ 020,070 ListBox oListEmp12 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[4] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp12,oListEmp12,STR0149,STR0149+STR0112,.F.),oListEmp12:Refresh() )//Contratados#Contratados#a Termo Certo
	oListEmp12:SetArray(aListEmp12)
    oListEmp12:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp12:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp12:bLine := {|| {;
	aListEmp12[oListEmp12:nAT,01],;
	aListEmp12[oListEmp12:nAT,02],;
	aListEmp12[oListEmp12:nAT,03],;
	aListEmp12[oListEmp12:nAT,04],;
	aListEmp12[oListEmp12:nAT,05],; 
	aListEmp12[oListEmp12:nAT,06],;
	aListEmp12[oListEmp12:nAT,07],;
	aListEmp12[oListEmp12:nAT,08],;						
	aListEmp12[oListEmp12:nAT,09]}}
	//========================================================================================================	
	@ 085,010 Say STR0149 												Size  060,009 PIXEL OF oPasta:aDialogs[4]//Contratados
	@ 095,010 Say STR0113	 											Size  060,009 PIXEL OF oPasta:aDialogs[4]//a termo incerto

	@ 070,070 ListBox oListEmp13 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[4] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp13,oListEmp13,STR0149,STR0149+STR0113,.F.),oListEmp13:Refresh() )//Contratados#Contratos#a Termo InCerto
	oListEmp13:SetArray(aListEmp13)
    oListEmp13:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp13:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp13:bLine := {|| {;
	aListEmp13[oListEmp13:nAT,01],;
	aListEmp13[oListEmp13:nAT,02],;
	aListEmp13[oListEmp13:nAT,03],;
	aListEmp13[oListEmp13:nAT,04],;
	aListEmp13[oListEmp13:nAT,05],; 
	aListEmp13[oListEmp13:nAT,06],;
	aListEmp13[oListEmp13:nAT,07],;
	aListEmp13[oListEmp13:nAT,08],;						
	aListEmp13[oListEmp13:nAT,09]}}
	//========================================================================================================
	@ 130,010 Say STR0149+STR0154													Size  060,009 PIXEL OF oPasta:aDialogs[4]//Contratados#a termo
	@ 140,010 Say STR0150			 												Size  060,009 PIXEL OF oPasta:aDialogs[4]//que passaram ao
	@ 150,010 Say STR0151+STR0148													Size  060,009 PIXEL OF oPasta:aDialogs[4]//Quadro#Permanente

	@ 120,070 ListBox oListEmp14 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[4] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp14,oListEmp14,STR0144,STR0149+STR0154+STR0150+STR0151+STR0148,.F.),oListEmp14:Refresh() )//Contratados#a termo#Contratados#que passaram ao#quadro#permanente
	oListEmp14:SetArray(aListEmp14)
    oListEmp14:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp14:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp14:SetArray(aListEmp14)
	oListEmp14:bLine := {|| {;
	aListEmp14[oListEmp14:nAT,01],;
	aListEmp14[oListEmp14:nAT,02],;
	aListEmp14[oListEmp14:nAT,03],;
	aListEmp14[oListEmp14:nAT,04],;
	aListEmp14[oListEmp14:nAT,05],; 
	aListEmp14[oListEmp14:nAT,06],;
	aListEmp14[oListEmp14:nAT,07],;
	aListEmp14[oListEmp14:nAT,08],;						
	aListEmp14[oListEmp14:nAT,09]}}
	
	//========================================================================================================
	@ 180,010 Say STR0149+STR0154												Size  060,009 PIXEL OF oPasta:aDialogs[4]//Contratados#a termo
	@ 190,010 Say STR0152 														Size  060,009 PIXEL OF oPasta:aDialogs[4]//que transitaram
	@ 200,010 Say STR0153		 												Size  060,009 PIXEL OF oPasta:aDialogs[4]//do ano anterior
	@ 170,070 ListBox oListEmp15 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[4] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp15,oListEmp15,STR0149,STR0149+STR0154+STR0152+STR0153,.F.),oListEmp15:Refresh() )//Contratados#Contratados#a termo#uqe transitaram#do ano anterior
	oListEmp15:SetArray(aListEmp15)
    oListEmp15:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp15:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp15:bLine := {|| {;
	aListEmp15[oListEmp15:nAT,01],;
	aListEmp15[oListEmp15:nAT,02],;
	aListEmp15[oListEmp15:nAT,03],;
	aListEmp15[oListEmp15:nAT,04],;
	aListEmp15[oListEmp15:nAT,05],; 
	aListEmp15[oListEmp15:nAT,06],;
	aListEmp15[oListEmp15:nAT,07],;
	aListEmp15[oListEmp15:nAT,08],;						
	aListEmp15[oListEmp15:nAT,09]}}

	//========================================================================================================
	@ 230,010 Say STR0156 											Size  040,009 PIXEL OF oPasta:aDialogs[4]//Numero Medio Anual
	@ 240,010 Say STR0149											Size  040,009 PIXEL OF oPasta:aDialogs[4]//contratados
	@ 250,010 Say STR0154											Size  040,009 PIXEL OF oPasta:aDialogs[4]//a termo
	@ 220,070 ListBox oListEmp16 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[4] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp16,oListEmp16,STR0149,STR0156+STR0149+STR0154,.F.),oListEmp16:Refresh() )//#Contratados#Numero medio anual#contratados#a termo#
	oListEmp16:SetArray(aListEmp16)
    oListEmp16:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp16:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp16:bLine := {|| {;
	aListEmp16[oListEmp16:nAT,01],;
	aListEmp16[oListEmp16:nAT,02],;
	aListEmp16[oListEmp16:nAT,03],;
	aListEmp16[oListEmp16:nAT,04],;
	aListEmp16[oListEmp16:nAT,05],; 
	aListEmp16[oListEmp16:nAT,06],;
	aListEmp16[oListEmp16:nAT,07],;
	aListEmp16[oListEmp16:nAT,08],;						
	aListEmp16[oListEmp16:nAT,09]}}
	//========================================================================================================
	//Emprego - Parte 5
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
    //Movimentos de Saidas                                                                 
    //-----------------------------------------------------------------------------------------
	@ 005,005 TO  165,380 LABEL STR0124 PIXEL OF oPasta:aDialogs[5]//Movimentos de Saida
   
	//========================================================================================================
	@ 030,010 Say STR0160											Size  060,009 PIXEL OF oPasta:aDialogs[5]//Saida de pessoal 
	@ 040,010 Say STR0161											Size  060,009 PIXEL OF oPasta:aDialogs[5]// com Contrato
	@ 050,010 Say STR0148 											Size  060,009 PIXEL OF oPasta:aDialogs[5]//permanente 	


	@ 020,070 ListBox oListEmp17 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[5] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp17,oListEmp17,STR0124,STR0160+STR0161+STR0148,.F.),oListEmp17:Refresh() )//Movimentos de saida#Saida de pessoal#com contrato#permanente
	oListEmp17:SetArray(aListEmp17)
    oListEmp17:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp17:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp17:bLine := {|| {;
	aListEmp17[oListEmp17:nAT,01],;
	aListEmp17[oListEmp17:nAT,02],;
	aListEmp17[oListEmp17:nAT,03],;
	aListEmp17[oListEmp17:nAT,04],;
	aListEmp17[oListEmp17:nAT,05],; 
	aListEmp17[oListEmp17:nAT,06],;
	aListEmp17[oListEmp17:nAT,07],;
	aListEmp17[oListEmp17:nAT,08],;						
	aListEmp17[oListEmp17:nAT,09]}}
	//========================================================================================================	
	@ 080,010 Say STR0160												Size  060,009 PIXEL OF oPasta:aDialogs[5]//Saida de Pessoal
	@ 090,010 Say STR0161	 											Size  060,009 PIXEL OF oPasta:aDialogs[5]//Com contrato
	@ 100,010 Say STR0154	 											Size  060,009 PIXEL OF oPasta:aDialogs[5]//a Termo

	@ 070,070 ListBox oListEmp18 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[5] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp18,oListEmp18,STR0124,STR0160+STR0161+STR0154,.F.),oListEmp18:Refresh() )//Movimentos de saida#Saida do pessoal#com contrato#a termo
	oListEmp18:SetArray(aListEmp18)
    oListEmp18:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp18:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp18:bLine := {|| {;
	aListEmp18[oListEmp18:nAT,01],;
	aListEmp18[oListEmp18:nAT,02],;
	aListEmp18[oListEmp18:nAT,03],;
	aListEmp18[oListEmp18:nAT,04],;
	aListEmp18[oListEmp18:nAT,05],; 
	aListEmp18[oListEmp18:nAT,06],;
	aListEmp18[oListEmp18:nAT,07],;
	aListEmp18[oListEmp18:nAT,08],;						
	aListEmp18[oListEmp18:nAT,09]}}
	//========================================================================================================
	@ 135,010 Say STR0162			 									Size  060,009 PIXEL OF oPasta:aDialogs[5]//Saida de
	@ 145,010 Say STR0081+STR0121			 							Size  060,009 PIXEL OF oPasta:aDialogs[5]//outros#trabalhadores

	@ 120,070 ListBox oListEmp19 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[5] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp19,oListEmp19,STR0124,STR0162+STR0081+STR0121,.F.),oListEmp19:Refresh() )//Movimentos de Saida#Saida de#outros#trabalhadores
	oListEmp19:SetArray(aListEmp19)
    oListEmp19:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp19:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp19:SetArray(aListEmp19)
	oListEmp19:bLine := {|| {;
	aListEmp19[oListEmp19:nAT,01],;
	aListEmp19[oListEmp19:nAT,02],;
	aListEmp19[oListEmp19:nAT,03],;
	aListEmp19[oListEmp19:nAT,04],;
	aListEmp19[oListEmp19:nAT,05],; 
	aListEmp19[oListEmp19:nAT,06],;
	aListEmp19[oListEmp19:nAT,07],;
	aListEmp19[oListEmp19:nAT,08],;						
	aListEmp19[oListEmp19:nAT,09]}}

	@ 170,005 TO  280,380 LABEL STR0164+STR0116+STR0110+STR0111 PIXEL OF oPasta:aDialogs[5]//Motivo de Saida#do Pessoal#com contrato#Permanente"
	//-----------------------------------------------------------------------------------------
	//Motivo de Saida do Pessoal com contrato Permanente                                                                                                             
	//-----------------------------------------------------------------------------------------
	@ 180,010 ListBox oListEmp20 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 60,20,20,20,20,20,20,20,20,20 SIZE 370,090 Of oPasta:aDialogs[5] Pixel;                                                     
    ON DBLCLICK(EditTel("2",aListEmp20,oListEmp20,STR0164+STR0116+STR0110+STR0111,"",.T.),oListEmp20:Refresh() )
	oListEmp20:SetArray(aListEmp20)
    oListEmp20:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp20:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp20:bLine := {|| {;
	aListEmp20[oListEmp20:nAT,01],;
	aListEmp20[oListEmp20:nAT,02],;
	aListEmp20[oListEmp20:nAT,03],;
	aListEmp20[oListEmp20:nAT,04],;
	aListEmp20[oListEmp20:nAT,05],; 
	aListEmp20[oListEmp20:nAT,06],;
	aListEmp20[oListEmp20:nAT,07],;
	aListEmp20[oListEmp20:nAT,08],;						
	aListEmp20[oListEmp20:nAT,09]}}
	
	//========================================================================================================
	//Emprego - Parte 6
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
	//Motivo de Saida do Pessoal com contrato a termo                                                                                                            
	//-----------------------------------------------------------------------------------------
	@ 005,005 TO  090,380 LABEL STR0164+STR0116+STR0110+STR0154 PIXEL OF oPasta:aDialogs[6]//Motivo de Saida#do Pessoal#com contrato#a termo

	@ 020,010 ListBox oListEmp21 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 60,20,20,20,20,20,20,20,20,20 SIZE 370,060 Of oPasta:aDialogs[6] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp21,oListEmp21,STR0164+STR0116+STR0110+STR0154,"",.F.),oListEmp21:Refresh() )
	oListEmp21:SetArray(aListEmp21)
    oListEmp21:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp21:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListEmp21:bLine := {|| {;
	aListEmp21[oListEmp21:nAT,01],;
	aListEmp21[oListEmp21:nAT,02],;
	aListEmp21[oListEmp21:nAT,03],;
	aListEmp21[oListEmp21:nAT,04],;
	aListEmp21[oListEmp21:nAT,05],; 
	aListEmp21[oListEmp21:nAT,06],;
	aListEmp21[oListEmp21:nAT,07],;
	aListEmp21[oListEmp21:nAT,08],;						
	aListEmp21[oListEmp21:nAT,09]}}
	
	@ 100,005 TO  150,380 LABEL STR0081+" "+STR0164+STR0116+STR0110+STR0111+STR0114+STR0154 PIXEL OF oPasta:aDialogs[6]//Outros#Motivo de Saida#do Pessoal#com contrato#Permanente#ou#a Termo
	@ 110,010 ListBox oListEmp22 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 60,20,20,20,20,20,20,20,20,20 SIZE 370,030 Of oPasta:aDialogs[6] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp22,oListEmp22,STR0081+STR0164+STR0116,STR0096,.T.),oListEmp22:Refresh() )//Outros#Motivo de Saida#do Pessoal#Situacoes especiais de saida por impedimento prolongado 
	oListEmp22:SetArray(aListEmp22)
    oListEmp22:Lhscroll:=.F.//Desabilita o scroll horizontal                        
	oListEmp22:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListEmp22:bLine := {|| {;
	aListEmp22[oListEmp22:nAT,01],;
	aListEmp22[oListEmp22:nAT,02],;
	aListEmp22[oListEmp22:nAT,03],;
	aListEmp22[oListEmp22:nAT,04],;
	aListEmp22[oListEmp22:nAT,05],; 
	aListEmp22[oListEmp22:nAT,06],;
	aListEmp22[oListEmp22:nAT,07],;
	aListEmp22[oListEmp22:nAT,08],;						
	aListEmp22[oListEmp22:nAT,09]}}

    aHead:={}
	aCpoGDa:={"RGN_DESCR","RGN_QTD1"}
	DbSelectArea("SX3")                                                                                                             
	SX3->(DbSetOrder(2)) // Campo                                                                                                   
	For nX := 1 to Len(aCpoGDa)                                                                                                     
		If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
			Aadd(aHead,{ IIF(ALLTRIM(SX3->X3_CAMPO)=="RGN_DESCR",STR0038,STR0039),;                                                                                         
				SX3->X3_CAMPO	,;                                                                                                       
				SX3->X3_PICTURE,;                                                                                                       
				SX3->X3_TAMANHO,;                                                                                                       
				SX3->X3_DECIMAL,;                                                                                                       
				IIF(ALLTRIM(SX3->X3_CAMPO)=="RGN_DESCR","NaoVazio()",SX3->X3_VALID)	,;                                                                                                       
				SX3->X3_USADO	,;                                                                                                       
				SX3->X3_TIPO	,;                                                                                                       
				SX3->X3_F3 		,;                                                                                                       
				SX3->X3_CONTEXT,;                                                                                                       
				SX3->X3_CBOX	,;                                                                                                       
				SX3->X3_RELACAO})                                                                                                       
		Endif                                                                                                                         
	Next nX
	If Len(aListEmp23)==0  
		aAux := {}                                                                                                                      
		For nX := 1 to Len(aCpoGDa)                                                                                                     
			If DbSeek(aCpoGDa[nX])                                                                                                        
				Aadd(aAux,CriaVar(SX3->X3_CAMPO))                                                                                          
			Endif                                                                                                                         
		Next nX                                                                                                                         
		Aadd(aAux,.F.)                                                                                                                  
		Aadd(aListEmp23,aAux)                                                                                                                 
    Endif
	oGetProf:= MsNewGetDados():New(160,005,280,380,GD_INSERT+GD_UPDATE+GD_DELETE,,,,,,9,,,,oPasta:aDialogs[6],aHead,aListEmp23)                                   

	//========================================================================================================
	//Emprego - Parte 7
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
	//Promocoes                                                                                                            
	//-----------------------------------------------------------------------------------------
	@ 005,005 TO  215,380 LABEL STR0125 PIXEL OF oPasta:aDialogs[7]//Promocoes

	@ 045,010 Say STR0040										Size  060,009 PIXEL OF oPasta:aDialogs[7]//Por Antiguidade
	@ 020,070 ListBox oListEmp24 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[7] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp24,oListEmp24,STR0125,STR0040,.F.),oListEmp24:Refresh(),SumTot("1",aListEmp27,aListemp24,aListEmp25,aListEmp26,oListEmp27))//Promocoes#Por antiguidade
	oListEmp24:SetArray(aListEmp24)
    oListEmp24:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp24:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp24:bLine := {|| {;
	aListEmp24[oListEmp24:nAT,01],;
	aListEmp24[oListEmp24:nAT,02],;
	aListEmp24[oListEmp24:nAT,03],;
	aListEmp24[oListEmp24:nAT,04],;
	aListEmp24[oListEmp24:nAT,05],; 
	aListEmp24[oListEmp24:nAT,06],;
	aListEmp24[oListEmp24:nAT,07],;
	aListEmp24[oListEmp24:nAT,08],;						
	aListEmp24[oListEmp24:nAT,09]}}

	@ 090,010 Say STR0041	 										Size  060,009 PIXEL OF oPasta:aDialogs[7]//Por Merito
	@ 070,070 ListBox oListEmp25 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[7] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp25,oListEmp25,STR0125,STR0041,.F.),oListEmp25:Refresh(),SumTot("1",aListEmp27,aListemp24,aListEmp25,aListEmp26,oListEmp27))//Promocoes#por Merito
	oListEmp25:SetArray(aListEmp25)
    oListEmp25:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp25:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp25:bLine := {|| {;
	aListEmp25[oListEmp25:nAT,01],;
	aListEmp25[oListEmp25:nAT,02],;
	aListEmp25[oListEmp25:nAT,03],;
	aListEmp25[oListEmp25:nAT,04],;
	aListEmp25[oListEmp25:nAT,05],; 
	aListEmp25[oListEmp25:nAT,06],;
	aListEmp25[oListEmp25:nAT,07],;
	aListEmp25[oListEmp25:nAT,08],;						
	aListEmp25[oListEmp25:nAT,09]}}

	@ 140,010 Say STR0042 												Size  060,009 PIXEL OF oPasta:aDialogs[7]
	@ 120,070 ListBox oListEmp26 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[7] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp26,oListEmp26,STR0125,STR0042,.F.),oListEmp26:Refresh(),SumTot("1",aListEmp27,aListemp24,aListEmp25,aListEmp26,oListEmp27))//Promocoes#outras
	oListEmp26:SetArray(aListEmp26)
    oListEmp26:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp26:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp26:SetArray(aListEmp26)
	oListEmp26:bLine := {|| {;
	aListEmp26[oListEmp26:nAT,01],;
	aListEmp26[oListEmp26:nAT,02],;
	aListEmp26[oListEmp26:nAT,03],;
	aListEmp26[oListEmp26:nAT,04],;
	aListEmp26[oListEmp26:nAT,05],; 
	aListEmp26[oListEmp26:nAT,06],;
	aListEmp26[oListEmp26:nAT,07],;
	aListEmp26[oListEmp26:nAT,08],;						
	aListEmp26[oListEmp26:nAT,09]}}
	
	@ 190,010 Say STR0048												Size  060,009 PIXEL OF oPasta:aDialogs[7]//Total
	@ 170,070 ListBox oListEmp27 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[7] Pixel

    oListEmp27:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp27:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp27:SetArray(aListEmp27)
	oListEmp27:bLine := {|| {;
	aListEmp27[oListEmp27:nAT,01],;
	aListEmp27[oListEmp27:nAT,02],;
	aListEmp27[oListEmp27:nAT,03],;
	aListEmp27[oListEmp27:nAT,04],;
	aListEmp27[oListEmp27:nAT,05],; 
	aListEmp27[oListEmp27:nAT,06],;
	aListEmp27[oListEmp27:nAT,07],;
	aListEmp27[oListEmp27:nAT,08],;						
	aListEmp27[oListEmp27:nAT,09]}}

	//-----------------------------------------------------------------------------------------
	//Reclassificacoes\Reconversoes                                                                                                           
	//-----------------------------------------------------------------------------------------
	@ 225,005 TO  280,380 LABEL STR0043 	PIXEL OF oPasta:aDialogs[7]//"Reconversoes\Reclassificacoes"
	@ 250,010 Say STR0072								Size  060,009 PIXEL OF oPasta:aDialogs[7]//N∞Trabalhadores
	@ 235,070 ListBox oListEmp28 Fields ;
	HEADER "",STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 20,20,20,20,20,20,20,20,20,20 SIZE 300,040 Of oPasta:aDialogs[7] Pixel;
    ON DBLCLICK(EditTel("2",aListEmp28,oListEmp28,STR0043,STR0072,.F.),oListEmp28:Refresh() )//Reconversoes\Reclassificacoes#N∞Trabalhadores
	oListEmp28:SetArray(aListEmp28)
    oListEmp28:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp28:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp28:bLine := {|| {;
	aListEmp28[oListEmp28:nAT,01],;
	aListEmp28[oListEmp28:nAT,02],;
	aListEmp28[oListEmp28:nAT,03],;
	aListEmp28[oListEmp28:nAT,04],;
	aListEmp28[oListEmp28:nAT,05],; 
	aListEmp28[oListEmp28:nAT,06],;
	aListEmp28[oListEmp28:nAT,07],;
	aListEmp28[oListEmp28:nAT,08],;						
	aListEmp28[oListEmp28:nAT,09]}}
	//========================================================================================================
	//Emprego - Parte 8
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
	//Tempo de Trabalho
	//-----------------------------------------------------------------------------------------
	@ 005,005 TO  280,380 LABEL STR0044 PIXEL OF oPasta:aDialogs[8]//"Tempo de Trabalho"
	
	@ 015,010 TO  070,170 LABEL STR0045 PIXEL OF oPasta:aDialogs[8]//"PNT-Periodo Normal de Trabalho em Vigor em Dezembro"
	@ 015,180 TO  070,370 LABEL STR0126 PIXEL OF oPasta:aDialogs[8]//"N∞ de Horas "

	@ 080,010 TO  160,370 LABEL STR0182 PIXEL OF oPasta:aDialogs[8]//"Tipos de Horario predominante durante o ano"

	@ 170,010 TO  270,370 LABEL STR0189 PIXEL OF oPasta:aDialogs[8]//Trabalho Suplementar/Horas Extraordinarias

	@ 180,020 TO  260,130 LABEL STR0190 PIXEL OF oPasta:aDialogs[8]//Em dias Uteis
	@ 180,135 TO  260,250 LABEL STR0191 PIXEL OF oPasta:aDialogs[8]//Em dia de descanso complementar e feriados
	@ 180,255 TO  260,365 LABEL STR0192 PIXEL OF oPasta:aDialogs[8]//Em dia de descanso obrigatorio

	//@ 015,010 Say STR0045 Size  160,009 PIXEL OF oPasta:aDialogs[8]//"PNT-Periodo Normal de Trabalho em Vigor em Dezembro"
    aHead:={}
	aCpoGDa:={"RGN_PNTHRS","RGN_QTD1"}
	DbSelectArea("SX3")                                                                                                             
	SX3->(DbSetOrder(2)) // Campo                                                                                                   
	For nX := 1 to Len(aCpoGDa)                                                                                                     
		If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
			Aadd(aHead,{ IIF(ALLTRIM(SX3->X3_CAMPO)=="RGN_PNTHRS",STR0130,STR0072),;//PNT Hr Semanais#N∞ Trabalhadores                                                                                         
				SX3->X3_CAMPO	,;                                                                                                       
				SX3->X3_PICTURE,;                                                                                                       
				SX3->X3_TAMANHO,;                                                                                                       
				SX3->X3_DECIMAL,;                                                                                                       
				IIF(ALLTRIM(SX3->X3_CAMPO)=="RGN_PNTHRS","NaoVazio()",SX3->X3_VALID)	,;                                                                                                       
				SX3->X3_USADO	,;                                                                                                       
				SX3->X3_TIPO	,;                                                                                                       
				SX3->X3_F3 		,;                                                                                                       
				SX3->X3_CONTEXT,;                                                                                                       
				SX3->X3_CBOX	,;                                                                                                       
				SX3->X3_RELACAO})                                                                                                       
		Endif                                                                                                                         
	Next nX
	If Len(aListEmp29)==0  
		aAux := {}                                                                                                                      
		For nX := 1 to Len(aCpoGDa)                                                                                                     
			If DbSeek(aCpoGDa[nX])
				If nX==1
					Aadd(aAux,Space(6))                                                                                          				
				Else
					Aadd(aAux,CriaVar(SX3->X3_CAMPO))                                                                                          
				Endif
			Endif                                                                                                                         
		Next nX                                                                                                                         
		Aadd(aAux,.F.)                                                                                                                  
		Aadd(aListEmp29,aAux)                                                                                                                 
    Endif
	oGetPNT:= MsNewGetDados():New(025,015,65,160,GD_INSERT+GD_UPDATE+GD_DELETE,,,,,,12,,,,oPasta:aDialogs[8],aHead,aListEmp29)                                   

	
//	@ 030,340 Say STR0126		 				              			Size  060,009 PIXEL OF oPasta:aDialogs[8]//"N∞ de Horas "	                                 
//	@ 035,220 Say Replicate("_",150)        							Size  150,009 PIXEL OF oPasta:aDialogs[8]
	@ 035,190 Say STR0180 			Size  130,009 PIXEL OF oPasta:aDialogs[8]//Potencia maximo anual(Horas Trabalhaveis)   
	@ 035,320 MsGet oHMaxAnual Var nHMaxAnual	Picture "@E 999999"		Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	@ 045,190 Say STR0181 			Size  130,009 PIXEL OF oPasta:aDialogs[8]//Total de Horas Efectivamente Trabalhadas       
	@ 045,320 MsGet oHEfecTrab Var nHEfecTrab	Picture "@E 999999"		Size  033,009 PIXEL OF oPasta:aDialogs[8]	

	//@ 090,010 Say STR0182		Size  115,009 PIXEL OF oPasta:aDialogs[8]//"Tipos de Horario predominante durante o ano"
	@ 090,130 Say STR0072		Size  060,009 PIXEL OF oPasta:aDialogs[8]//N∞ Trabalhadores
	//@ 090,210 Say STR0182 		Size  115,009 PIXEL OF oPasta:aDialogs[8]//"Tipos de Horario predominante durante o ano"
	@ 090,330 Say STR0072		Size  060,009 PIXEL OF oPasta:aDialogs[8]//N∞ Trabalhadores
	//@ 090,010 Say Replicate("_",165)        							Size  165,009 PIXEL OF oPasta:aDialogs[8]
	//@ 090,210 Say Replicate("_",165)        							Size  165,009 PIXEL OF oPasta:aDialogs[8]
	
	@ 105,030 Say STR0183												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Horario normal fixo 
	@ 105,130 MsGet oHNorFix Var nHNorFix	   	Picture "@E 999999" 	Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	@ 105,210 Say STR0184 												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Horario irregular e/ou mÛvel       
	@ 105,325 MsGet oHIrreg   Var nHIrreg		Picture "@E 999999"		Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	
	@ 115,030 Say STR0185												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Horario Normal flexivel
	@ 115,130 MsGet oHNorFlex Var nHNorFlex		Picture "@E 999999" 	Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	@ 115,210 Say STR0186												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Horario Reduzido       
	@ 115,325 MsGet oHReduz   Var nHReduz		Picture "@E 999999"		Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	
	@ 125,030 Say STR0187 		   										Size  080,009 PIXEL OF oPasta:aDialogs[8]//Horario de Turno   
	@ 125,130 MsGet oHTurno   Var nHTurno		Picture "@E 999999"		Size  033,009 PIXEL OF oPasta:aDialogs[8]	
	@ 125,210 Say STR0188 												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Isencao de Horario      
	@ 125,325 MsGet oHIsencao Var nHIsencao		Picture "@E 999999" 	Size  033,009 PIXEL OF oPasta:aDialogs[8]	

	@ 135,030 Say STR0081												Size  080,009 PIXEL OF oPasta:aDialogs[8]//Outros
	@ 135,130 MsGet oHOutros Var nHOutros		Picture "@E 999999" 	Size  033,009 PIXEL OF oPasta:aDialogs[8]	    

//	@ 170,010 Say STR0189 												Size  120,009 PIXEL OF oPasta:aDialogs[8]//Trabalho Suplementar/Horas Extraordinarias
//	@ 175,010 Say Replicate("_",360)        							Size  360,009 PIXEL OF oPasta:aDialogs[8]	
//	@ 190,010 Say STR0190 												Size  100,009 PIXEL OF oPasta:aDialogs[8]//Em dias Uteis
//	@ 190,140 Say STR0191												Size  120,009 PIXEL OF oPasta:aDialogs[8]//Em dia de descanso complementar e feriados
//	@ 190,270 Say STR0192 												Size  100,009 PIXEL OF oPasta:aDialogs[8]//Em dia de descanso obrigatorio
//	@ 200,010 Say Replicate("-",100)        							Size  100,009 PIXEL OF oPasta:aDialogs[8]
//	@ 200,140 Say Replicate("-",110)        							Size  110,009 PIXEL OF oPasta:aDialogs[8]
//	@ 200,270 Say Replicate("-",100)        							Size  100,009 PIXEL OF oPasta:aDialogs[8]

	@ 210,025 ListBox oListEmp30 Fields ;
	HEADER "",STR0126,"",;//"N∞ de Horas"
	COLSIZES 30,50,10 SIZE 90,040 Of oPasta:aDialogs[8] Pixel;
	On DBLCLICK (EditCell(aListEmp30,oListEmp30,.T.,.F.,0,.F.),oListEmp30:Refresh())
	oListEmp30:SetArray(aListEmp30)
    oListEmp30:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp30:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp30:bLine := {|| {;
	aListEmp30[oListEmp30:nAT,01],;
	aListEmp30[oListEmp30:nAT,02]}}	                            

	@ 210,140 ListBox oListEmp31 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,10 SIZE 90,040 Of oPasta:aDialogs[8] Pixel;
	On DBLCLICK (EditCell(aListEmp31,oListEmp31,.T.,.F.,0,.F.),oListEmp31:Refresh())
	oListEmp31:SetArray(aListEmp31)
    oListEmp31:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp31:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp31:bLine := {|| {;
	aListEmp31[oListEmp31:nAT,01],;
	aListEmp31[oListEmp31:nAT,02]}}	                            

	@ 210,260 ListBox oListEmp32 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,10 SIZE 90,040 Of oPasta:aDialogs[8] Pixel;
	On DBLCLICK (EditCell(aListEmp32,oListEmp32,.T.,.F.,0,.F.),oListEmp32:Refresh())
	oListEmp32:SetArray(aListEmp32)
    oListEmp32:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp32:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp32:bLine := {|| {;
	aListEmp32[oListEmp32:nAT,01],;
	aListEmp32[oListEmp32:nAT,02]}}	                            
	
	//========================================================================================================
	//Emprego - Parte 9
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
    //Tempo de trabalho
    //-----------------------------------------------------------------------------------------
	@ 005,005 TO  280,380 LABEL STR0044 PIXEL OF oPasta:aDialogs[9]//"Tempo de Trabalho"

	@ 015,008 TO  063,180 LABEL "" 							PIXEL OF oPasta:aDialogs[9]
	@ 035,010 Say STR0193									Size  050,009 PIXEL OF oPasta:aDialogs[9]//"Por acidente" 
	@ 045,010 Say STR0194									Size  050,009 PIXEL OF oPasta:aDialogs[9]//"de Trabalho"	
	@ 020,060 ListBox oListEmp33 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp33,oListEmp33,.T.,.F.,0,.F.),oListEmp33:Refresh())
	oListEmp33:SetArray(aListEmp33)
    oListEmp33:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp33:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp33:bLine := {|| {;
	aListEmp33[oListEmp33:nAT,01],;
	aListEmp33[oListEmp33:nAT,02],;	
	aListEmp33[oListEmp33:nAT,03]}}	                            

	@ 065,008 TO  165,180 LABEL "" 							PIXEL OF oPasta:aDialogs[9]
	@ 085,010 Say STR0195 									Size  050,009 PIXEL OF oPasta:aDialogs[9]//Por Doenca
	@ 095,010 Say STR0196									Size  050,009 PIXEL OF oPasta:aDialogs[9]//(Total)	
	@ 070,060 ListBox oListEmp34 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp34,oListEmp34,.T.,.F.,0,.F.),oListEmp34:Refresh())
	oListEmp34:SetArray(aListEmp34)
    oListEmp34:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp34:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp34:bLine := {|| {;
	aListEmp34[oListEmp34:nAT,01],;
	aListEmp34[oListEmp34:nAT,02],;	
	aListEmp34[oListEmp34:nAT,03]}}	                            

	@ 135,020 Say STR0195							Size  050,009 PIXEL OF oPasta:aDialogs[9]//Por Doencas
	@ 145,020 Say STR0197							Size  050,009 PIXEL OF oPasta:aDialogs[9]//Profissionais	
	@ 120,060 ListBox oListEmp35 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp35,oListEmp35,.T.,.F.,0,.F.),oListEmp35:Refresh())
	oListEmp35:SetArray(aListEmp36)
    oListEmp35:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp35:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp35:bLine := {|| {;
	aListEmp35[oListEmp35:nAT,01],;
	aListEmp35[oListEmp35:nAT,02],;	
	aListEmp35[oListEmp35:nAT,03]}}	                            

	@ 167,008 TO  215,180 LABEL "" 							PIXEL OF oPasta:aDialogs[9]            
	@ 185,010 Say STR0198 							Size  050,009 PIXEL OF oPasta:aDialogs[9]//Por Suspensoes
	@ 195,010 Say STR0199							Size  050,009 PIXEL OF oPasta:aDialogs[9]//disciplinares	
	@ 170,060 ListBox oListEmp36 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp36,oListEmp36,.T.,.F.,0,.F.),oListEmp36:Refresh())
	oListEmp36:SetArray(aListEmp36)
    oListEmp36:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp36:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp36:bLine := {|| {;
	aListEmp36[oListEmp36:nAT,01],;
	aListEmp36[oListEmp36:nAT,02],;	
	aListEmp36[oListEmp36:nAT,03]}}	                            

	@ 217,008 TO  275,180 LABEL "" 							PIXEL OF oPasta:aDialogs[9]            
	@ 235,010 Say STR0201 							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"Por Assistencia"
	@ 245,010 Say STR0202							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"inadiavel"	
	@ 220,060 ListBox oListEmp37 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp37,oListEmp37,.T.,.F.,0,.F.),oListEmp37:Refresh())
	oListEmp37:SetArray(aListEmp37)
    oListEmp37:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp37:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp37:bLine := {|| {;
	aListEmp37[oListEmp37:nAT,01],;
	aListEmp37[oListEmp37:nAT,02],;	
	aListEmp37[oListEmp37:nAT,03]}}	                            


	@ 015,185 TO  063,375 LABEL "" 							PIXEL OF oPasta:aDialogs[9]
	@ 035,190 Say STR0203 							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"Por Maternidade"
	@ 045,190 Say STR0204							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"\paternidade"	
	@ 020,250 ListBox oListEmp38 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp38,oListEmp38,.T.,.F.,0,.F.),oListEmp38:Refresh())
	oListEmp38:SetArray(aListEmp38)
    oListEmp38:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp38:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp38:bLine := {|| {;
	aListEmp38[oListEmp38:nAT,01],;
	aListEmp38[oListEmp38:nAT,02],;
	aListEmp38[oListEmp38:nAT,03]}}	                            

	@ 065,185 TO  113,375 LABEL "" 							PIXEL OF oPasta:aDialogs[9]
	@ 085,190 Say STR0205 							Size  050,009 PIXEL OF oPasta:aDialogs[9]//Por Outras
	@ 095,190 Say STR0206							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"causas"	
	@ 070,250 ListBox oListEmp39 Fields ;
	HEADER "",STR0155,STR0126,"",;//#"N∞ de Ocorr."#"N∞ de Horas "
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp39,oListEmp39,.T.,.F.,0,.F.),oListEmp39:Refresh())
	oListEmp39:SetArray(aListEmp39)
    oListEmp39:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp39:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp39:bLine := {|| {;
	aListEmp39[oListEmp39:nAT,01],;
	aListEmp39[oListEmp39:nAT,02],;
	aListEmp39[oListEmp39:nAT,03]}}	                            

	@ 115,185 TO  275,375 LABEL "" 							PIXEL OF oPasta:aDialogs[9]
	@ 130,190 Say STR0207 						Size  050,009 PIXEL OF oPasta:aDialogs[9]//"Total de ausencias"
	@ 140,190 Say STR0208							Size  050,009 PIXEL OF oPasta:aDialogs[9]//"(Remuneradas e"	
	@ 150,190 Say STR0209 						Size  050,009 PIXEL OF oPasta:aDialogs[9]//"nao remuneradas)" 
	@ 120,250 ListBox oListEmp40 Fields ;
	HEADER "",STR0155,STR0126,"",;
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	//On DBLCLICK (EditCell(aListEmp40,oListEmp40,.T.,.F.,0),oListEmp40:Refresh())
	oListEmp40:SetArray(aListEmp40)
    oListEmp40:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp40:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp40:bLine := {|| {;
	aListEmp40[oListEmp40:nAT,01],;
	aListEmp40[oListEmp40:nAT,02],;
	aListEmp40[oListEmp40:nAT,03]}}	                            

	@ 185,200 Say STR0210 							Size  050,009 PIXEL OF oPasta:aDialogs[9]
	@ 195,200 Say STR0211							Size  050,009 PIXEL OF oPasta:aDialogs[9]	
	@ 170,250 ListBox oListEmp41 Fields ;
	HEADER "",STR0155,STR0126,"",;
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp41,oListEmp41,.T.,.F.,0,.F.),oListEmp41:Refresh(),SumTot("2",aListEmp40,aListEmp41,aListEmp42,,oListEmp40))
	oListEmp41:SetArray(aListEmp41)
    oListEmp41:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp41:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp41:bLine := {|| {;
	aListEmp41[oListEmp41:nAT,01],;
	aListEmp41[oListEmp41:nAT,02],;
	aListEmp41[oListEmp41:nAT,03]}}	                            
	@ 235,200 Say STR0210 								Size  050,009 PIXEL OF oPasta:aDialogs[9]
	@ 245,200 Say STR0212								Size  050,009 PIXEL OF oPasta:aDialogs[9]	
	@ 220,250 ListBox oListEmp42 Fields ;
	HEADER "",STR0155,STR0126,"",;
	COLSIZES 30,30,30,20 SIZE 110,040 Of oPasta:aDialogs[9] Pixel;
	On DBLCLICK (EditCell(aListEmp42,oListEmp42,.T.,.F.,0,.F.),oListEmp42:Refresh(),SumTot("2",aListEmp40,aListEmp41,aListEmp42,,oListEmp40))
	oListEmp42:SetArray(aListEmp42)
    oListEmp42:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp42:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp42:bLine := {|| {;
	aListEmp42[oListEmp42:nAT,01],;
	aListEmp42[oListEmp42:nAT,02],;
	aListEmp42[oListEmp42:nAT,03]}}	                            


	//========================================================================================================
	//Emprego - Parte 10
	//========================================================================================================	
	//-----------------------------------------------------------------------------------------
    //Contratos a Termo(durante o ano)                                                                  
    //-----------------------------------------------------------------------------------------
	@ 005,005 TO  280,380 LABEL STR0215 PIXEL OF oPasta:aDialogs[10]//"Ausencias ao Trabalho"

	@ 040,010 Say STR0216 								Size  100,009 PIXEL OF oPasta:aDialogs[10]//"Por formacao profissional"
	@ 020,100 ListBox oListEmp43 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,20 SIZE 100,040 Of oPasta:aDialogs[10] Pixel;
	On DBLCLICK (EditCell(aListEmp43,oListEmp43,.T.,.F.,0,.F.),oListEmp43:Refresh())
	oListEmp43:SetArray(aListEmp43)
    oListEmp43:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp43:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp43:bLine := {|| {;
	aListEmp43[oListEmp43:nAT,01],;
	aListEmp43[oListEmp43:nAT,02]}}	                            
	@ 090,010 Say STR0217							Size  100,009 PIXEL OF oPasta:aDialogs[10]//"Por reducao legal da atividade"
	@ 070,100 ListBox oListEmp44 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,20 SIZE 100,040 Of oPasta:aDialogs[10] Pixel;
	On DBLCLICK (EditCell(aListEmp44,oListEmp44,.T.,.F.,0,.F.),oListEmp44:Refresh())
	oListEmp44:SetArray(aListEmp44)
    oListEmp44:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp44:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp44:bLine := {|| {;
	aListEmp44[oListEmp44:nAT,01],;
	aListEmp44[oListEmp44:nAT,02]}}	                            

	@ 140,010 Say STR0218 									Size  100,009 PIXEL OF oPasta:aDialogs[10]//"Por desemprego interno"
	@ 120,100 ListBox oListEmp45 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,20 SIZE 100,040 Of oPasta:aDialogs[10] Pixel;
	On DBLCLICK (EditCell(aListEmp45,oListEmp45,.T.,.F.,0,.F.),oListEmp45:Refresh())
	oListEmp45:SetArray(aListEmp45)
    oListEmp45:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp45:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp45:bLine := {|| {;
	aListEmp45[oListEmp45:nAT,01],;
	aListEmp45[oListEmp45:nAT,02]}}	                            
	
	
	@ 190,010 Say STR0219									Size  100,009 PIXEL OF oPasta:aDialogs[10]//"Por descanso suplementar"
	@ 170,100 ListBox oListEmp46 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,20 SIZE 100,040 Of oPasta:aDialogs[10] Pixel;
	On DBLCLICK (EditCell(aListEmp46,oListEmp46,.T.,.F.,0,.F.),oListEmp46:Refresh())
	oListEmp46:SetArray(aListEmp46)
    oListEmp46:Lhscroll:=.F.//Desabilita ol scroll horizontal    
	oListEmp46:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp46:bLine := {|| {;
	aListEmp46[oListEmp46:nAT,01],;
	aListEmp46[oListEmp46:nAT,02]}}	                            

	@ 240,010 Say STR0220 									Size  100,009 PIXEL OF oPasta:aDialogs[10]//"Por Greves/paralizacoes"
	@ 220,100 ListBox oListEmp47 Fields ;
	HEADER "",STR0126,"",;
	COLSIZES 30,50,20 SIZE 100,040 Of oPasta:aDialogs[10] Pixel;
	On DBLCLICK (EditCell(aListEmp47,oListEmp47,.T.,.F.,0,.F.),oListEmp47:Refresh())
	oListEmp47:SetArray(aListEmp47)
    oListEmp47:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListEmp47:LVscroll:=.T.//Desabilita o scroll Vertical 
	oListEmp47:bLine := {|| {;
	aListEmp47[oListEmp47:nAT,01],;
	aListEmp47[oListEmp47:nAT,02]}}	                            

	DEFINE SBUTTON FROM 298, 308 TYPE 1 ACTION (nOpc:=1,oDlg1:End()) ENABLE OF oDlg1
	DEFINE SBUTTON FROM 298, 351 TYPE 2 ACTION (oDlg1:End()) ENABLE OF oDlg1

ACTIVATE MSDIALOG oDlg1 CENTERED    
//==============================================================================================================================================
//==================================Gravacao dos dados da Empresa do Balanco Social=============================================================                                                                              
//==============================================================================================================================================
If nOpc==1       
	//Item 1.1 - Pessoas ao ServiÁo em 31 de Dezembro (Reparticao de efetivos)
	Aadd(aGravFun,{"F","1.01","0101"," "," "," "," ",aListEmp1[1][2],aListEmp1[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.01","0102"," "," "," "," ",aListEmp1[1][3],aListEmp1[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.01","0103"," "," "," "," ",aListEmp1[1][4],aListEmp1[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.01","0104"," "," "," "," ",aListEmp1[1][5],aListEmp1[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.01","0105"," "," "," "," ",aListEmp1[1][6],aListEmp1[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.01","0106"," "," "," "," ",aListEmp1[1][7],aListEmp1[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.01","0107"," "," "," "," ",aListEmp1[1][8],aListEmp1[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.01","0108"," "," "," "," ",aListEmp1[1][9],aListEmp1[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.1.1 - Com Contrato Permanente(Reparticao de efetivos)
	Aadd(aGravFun,{"F","1.01.1","0101"," "," "," "," ",aListEmp2[1][2],aListEmp2[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.01.1","0102"," "," "," "," ",aListEmp2[1][3],aListEmp2[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.01.1","0103"," "," "," "," ",aListEmp2[1][4],aListEmp2[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.01.1","0104"," "," "," "," ",aListEmp2[1][5],aListEmp2[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.01.1","0105"," "," "," "," ",aListEmp2[1][6],aListEmp2[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.01.1","0106"," "," "," "," ",aListEmp2[1][7],aListEmp2[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.01.1","0107"," "," "," "," ",aListEmp2[1][8],aListEmp2[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.01.1","0108"," "," "," "," ",aListEmp2[1][9],aListEmp2[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.1.2 - Com Contrato a Termo Certo(Reparticao de efetivos)
	Aadd(aGravFun,{"F","1.01.2","0101"," "," "," "," ",aListEmp3[1][2],aListEmp3[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.01.2","0102"," "," "," "," ",aListEmp3[1][3],aListEmp3[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.01.2","0103"," "," "," "," ",aListEmp3[1][4],aListEmp3[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.01.2","0104"," "," "," "," ",aListEmp3[1][5],aListEmp3[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.01.2","0105"," "," "," "," ",aListEmp3[1][6],aListEmp3[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.01.2","0106"," "," "," "," ",aListEmp3[1][7],aListEmp3[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.01.2","0107"," "," "," "," ",aListEmp3[1][8],aListEmp3[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.01.2","0108"," "," "," "," ",aListEmp3[1][9],aListEmp3[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.1.3 - Com Contrato a Termo Incerto(Reparticao de efetivos)
	Aadd(aGravFun,{"F","1.01.3","0101"," "," "," "," ",aListEmp4[1][2],aListEmp4[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.01.3","0102"," "," "," "," ",aListEmp4[1][3],aListEmp4[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.01.3","0103"," "," "," "," ",aListEmp4[1][4],aListEmp4[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.01.3","0104"," "," "," "," ",aListEmp4[1][5],aListEmp4[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.01.3","0105"," "," "," "," ",aListEmp4[1][6],aListEmp4[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.01.3","0106"," "," "," "," ",aListEmp4[1][7],aListEmp4[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.01.3","0107"," "," "," "," ",aListEmp4[1][8],aListEmp4[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.01.3","0108"," "," "," "," ",aListEmp4[1][9],aListEmp4[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.1.4 - Outros(Reparticao de efetivos)
	Aadd(aGravFun,{"F","1.01.4","0101"," "," "," "," ",aListEmp5[1][2],aListEmp5[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.01.4","0102"," "," "," "," ",aListEmp5[1][3],aListEmp5[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.01.4","0103"," "," "," "," ",aListEmp5[1][4],aListEmp5[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.01.4","0104"," "," "," "," ",aListEmp5[1][5],aListEmp5[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.01.4","0105"," "," "," "," ",aListEmp5[1][6],aListEmp5[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.01.4","0106"," "," "," "," ",aListEmp5[1][7],aListEmp5[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.01.4","0107"," "," "," "," ",aListEmp5[1][8],aListEmp5[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.01.4","0108"," "," "," "," ",aListEmp5[1][9],aListEmp5[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.2 - Numero Medio de pessoas durante o ano
	Aadd(aGravFun,{"F","1.02","0101"," "," "," "," ",aListEmp6[1][2],aListEmp6[2][2],0,0})//Dirigentes
	Aadd(aGravFun,{"F","1.02","0102"," "," "," "," ",aListEmp6[1][3],aListEmp6[2][3],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.02","0103"," "," "," "," ",aListEmp6[1][4],aListEmp6[2][4],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.02","0104"," "," "," "," ",aListEmp6[1][5],aListEmp6[2][5],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.02","0105"," "," "," "," ",aListEmp6[1][6],aListEmp6[2][6],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.02","0106"," "," "," "," ",aListEmp6[1][7],aListEmp6[2][7],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.02","0107"," "," "," "," ",aListEmp6[1][8],aListEmp6[2][8],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.02","0108"," "," "," "," ",aListEmp6[1][9],aListEmp6[2][9],0,0})//Praticantes\Aprendizes
	//Item 1.3 - Estrutura Et·ria do pessoal da empresa em 31 de dezembro
	Aadd(aGravFun,{"F","1.03","0201" ," "," "," "," ",aListEmp7[1,2],aListEmp7[1,3] ,0,0})//Ate 15 Anos
	Aadd(aGravFun,{"F","1.03","0202" ," "," "," "," ",aListEmp7[2,2],aListEmp7[2,3] ,0,0})//De 16 a 17 Anos
	Aadd(aGravFun,{"F","1.03","0203" ," "," "," "," ",aListEmp7[3,2],aListEmp7[3,3] ,0,0})//De 18 a 24 Anos
	Aadd(aGravFun,{"F","1.03","0204" ," "," "," "," ",aListEmp7[4,2],aListEmp7[4,3],0,0})//De 25 a 29 Anos
	Aadd(aGravFun,{"F","1.03","0205" ," "," "," "," ",aListEmp7[5,2],aListEmp7[5,3],0,0})//De 30 a 34 Anos
	Aadd(aGravFun,{"F","1.03","0206" ," "," "," "," ",aListEmp7[6,2],aListEmp7[6,3],0,0})//De 35 a 39 Anos
	Aadd(aGravFun,{"F","1.03","0207" ," "," "," "," ",aListEmp7[7,2],aListEmp7[7,3],0,0})//De 40 a 44 Anos
	Aadd(aGravFun,{"F","1.03","0208" ," "," "," "," ",aListEmp7[8,2],aListEmp7[8,3],0,0})//De 45 a 49 Anos
	Aadd(aGravFun,{"F","1.03","0209" ," "," "," "," ",aListEmp7[9,2],aListEmp7[9,3],0,0})//De 50 a 54 Anos
	Aadd(aGravFun,{"F","1.03","0210" ," "," "," "," ",aListEmp7[10,2],aListEmp7[10,3],0,0})//De 55 a 59 Anos
	Aadd(aGravFun,{"F","1.03","0211" ," "," "," "," ",aListEmp7[11,2],aListEmp7[11,3],0,0})//De 60 a 61 Anos
	Aadd(aGravFun,{"F","1.03","0212" ," "," "," "," ",aListEmp7[12,2],aListEmp7[12,3],0,0})//De 62 a 64 Anos
	Aadd(aGravFun,{"F","1.03","0213" ," "," "," "," ",aListEmp7[13,2],aListEmp7[13,3],0,0})//De 65 e mais Anos  
	//item 1.4 - Media Etaria
	Aadd(aGravFun,{"F","1.04"," " ," "," "," "," ",nNivEtMed,0,0,0})	
	//Item 1.5 - Nivel de Antiguidade do pessoal ao servico em 31 de dezembro
	Aadd(aGravFun,{"F","1.05","0301" ," "," "," "," ",aListEmp8[1][2],aListEmp8[1,3],0,0})//Ate 1 Ano
	Aadd(aGravFun,{"F","1.05","0302" ," "," "," "," ",aListEmp8[2][2],aListEmp8[2,3],0,0})//Mais de 1 ate 2 Anos
	Aadd(aGravFun,{"F","1.05","0303" ," "," "," "," ",aListEmp8[3][2],aListEmp8[3,3],0,0})//Mais de 2 ate 5 Anos
	Aadd(aGravFun,{"F","1.05","0304" ," "," "," "," ",aListEmp8[4][2],aListEmp8[4,3],0,0})//Mais de 5 ate 10 Anos
	Aadd(aGravFun,{"F","1.05","0305" ," "," "," "," ",aListEmp8[5][2],aListEmp8[5,3],0,0})//Mais de 10 ate 15 Anos
	Aadd(aGravFun,{"F","1.05","0306" ," "," "," "," ",aListEmp8[6][2],aListEmp8[6,3],0,0})//Mais de 15 Anos

	//Item 1.6 - Trabalhadores Estrangeiros
	Aadd(aGravFun,{"F","1.06","0401" ," "," "," "," ",aListEmp9[1][2],aListEmp9[1][3] ,0,0})//Paises da Uniao Europeia
	Aadd(aGravFun,{"F","1.06","0402" ," "," "," "," ",aListEmp9[2][2],aListEmp9[2][3] ,0,0})//Paises Africanos da Lingua Oficial portuguessa
	Aadd(aGravFun,{"F","1.06","0403" ," "," "," "," ",aListEmp9[3][2],aListEmp9[3][3] ,0,0})//Brasil
	Aadd(aGravFun,{"F","1.06","0404" ," "," "," "," ",aListEmp9[4][2],aListEmp9[4][3] ,0,0})//Outros Paises
	//Item 1.7 - Trabalhadores Deficientes
	Aadd(aGravFun,{"F","1.07"," "  ," "," "," "," ",aListEmp10[1][2],aListEmp10[1][3],0,0})//Deficientes
	//Item 1.8 - Estrutura de Niveis de HabilitaÁ„o do pessoal ao servico em 31 de dezembro
	Aadd(aGravFun,{"F","1.08","0501" ," "," "," "," ",aListEmp11[1][2],aListEmp11[1][3],0,0})//Inferior ao 1 ciclo do ensino basico
	Aadd(aGravFun,{"F","1.08","0502" ," "," "," "," ",aListEmp11[2][2],aListEmp11[2][3],0,0})//1 Ciclo de ensino basico
	Aadd(aGravFun,{"F","1.08","0503" ," "," "," "," ",aListEmp11[3][2],aListEmp11[3][3],0,0})//2 Ciclo de ensino basico
	Aadd(aGravFun,{"F","1.08","0504" ," "," "," "," ",aListEmp11[4][2],aListEmp11[4][3],0,0})//3 Ciclo de ensino basico
	Aadd(aGravFun,{"F","1.08","0505" ," "," "," "," ",aListEmp11[5][2],aListEmp11[5][3],0,0})//Ensino Secundario
	Aadd(aGravFun,{"F","1.08","0506" ," "," "," "," ",aListEmp11[6][2],aListEmp11[6][3],0,0})//Ensino Superior de Indole Profissional
	Aadd(aGravFun,{"F","1.08","0507" ," "," "," "," ",aListEmp11[7][2],aListEmp11[7][3],0,0})//Ensino Superior Politecnico
	Aadd(aGravFun,{"F","1.08","0508" ," "," "," "," ",aListEmp11[8][2],aListEmp11[8][3],0,0})//Ensino superior Universitario
	Aadd(aGravFun,{"F","1.08","0509" ," "," "," "," ",aListEmp11[9][2],aListEmp11[9][3],0,0})//Outros

	//Item 1.9.1 - Com Contrato a Termo Certo(Contratos a Termo)	
	Aadd(aGravFun,{"F","1.09.1","0102"," "," "," "," ",aListEmp12[1][2],aListEmp12[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.09.1","0103"," "," "," "," ",aListEmp12[1][3],aListEmp12[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.09.1","0104"," "," "," "," ",aListEmp12[1][4],aListEmp12[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.09.1","0105"," "," "," "," ",aListEmp12[1][5],aListEmp12[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.09.1","0106"," "," "," "," ",aListEmp12[1][6],aListEmp12[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.09.1","0107"," "," "," "," ",aListEmp12[1][7],aListEmp12[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.09.1","0108"," "," "," "," ",aListEmp12[1][8],aListEmp12[2][8],0,0})//Praticantes\Aprendizes

	//Item 1.9.2 - Contratos a Termo InCerto(Contratos a Termo)
	Aadd(aGravFun,{"F","1.09.2","0102"," "," "," "," ",aListEmp13[1][2],aListEmp13[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.09.2","0103"," "," "," "," ",aListEmp13[1][3],aListEmp13[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.09.2","0104"," "," "," "," ",aListEmp13[1][4],aListEmp13[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.09.2","0105"," "," "," "," ",aListEmp13[1][5],aListEmp13[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.09.2","0106"," "," "," "," ",aListEmp13[1][6],aListEmp13[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.09.2","0107"," "," "," "," ",aListEmp13[1][7],aListEmp13[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.09.2","0108"," "," "," "," ",aListEmp13[1][8],aListEmp13[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.9.3 - Contratados a Termo que passaram ao Q.Permanente(Contratos a Termo)
	Aadd(aGravFun,{"F","1.09.3","0102"," "," "," "," ",aListEmp14[1][2],aListEmp14[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.09.3","0103"," "," "," "," ",aListEmp14[1][3],aListEmp14[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.09.3","0104"," "," "," "," ",aListEmp14[1][4],aListEmp14[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.09.3","0105"," "," "," "," ",aListEmp14[1][5],aListEmp14[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.09.3","0106"," "," "," "," ",aListEmp14[1][6],aListEmp14[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.09.3","0107"," "," "," "," ",aListEmp14[1][7],aListEmp14[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.09.3","0108"," "," "," "," ",aListEmp14[1][8],aListEmp14[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.9.4 - Contratados a termo que transitaram do ano anterior (Contratos a Termo)
	Aadd(aGravFun,{"F","1.09.4","0102"," "," "," "," ",aListEmp15[1][2],aListEmp15[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.09.4","0103"," "," "," "," ",aListEmp15[1][3],aListEmp15[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.09.4","0104"," "," "," "," ",aListEmp15[1][4],aListEmp15[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.09.4","0105"," "," "," "," ",aListEmp15[1][5],aListEmp15[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.09.4","0106"," "," "," "," ",aListEmp15[1][6],aListEmp15[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.09.4","0107"," "," "," "," ",aListEmp15[1][7],aListEmp15[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.09.4","0108"," "," "," "," ",aListEmp15[1][8],aListEmp15[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.9.5 - Numero Medio de contratados (Contratos a Termo)
	Aadd(aGravFun,{"F","1.09.5","0102"," "," "," "," ",aListEmp16[1][2],aListEmp16[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.09.5","0103"," "," "," "," ",aListEmp16[1][3],aListEmp16[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.09.5","0104"," "," "," "," ",aListEmp16[1][4],aListEmp16[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.09.5","0105"," "," "," "," ",aListEmp16[1][5],aListEmp16[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.09.5","0106"," "," "," "," ",aListEmp16[1][6],aListEmp16[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.09.5","0107"," "," "," "," ",aListEmp16[1][7],aListEmp16[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.09.5","0108"," "," "," "," ",aListEmp16[1][8],aListEmp16[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.10.1 - Saida de Pessoal com Contrato Permanente(Movimento de Saida)
	Aadd(aGravFun,{"F","1.10.1","0102"," "," "," "," ",aListEmp17[1][2],aListEmp17[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.10.1","0103"," "," "," "," ",aListEmp17[1][3],aListEmp17[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.10.1","0104"," "," "," "," ",aListEmp17[1][4],aListEmp17[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.10.1","0105"," "," "," "," ",aListEmp17[1][5],aListEmp17[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.10.1","0106"," "," "," "," ",aListEmp17[1][6],aListEmp17[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.10.1","0107"," "," "," "," ",aListEmp17[1][7],aListEmp17[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.10.1","0108"," "," "," "," ",aListEmp17[1][8],aListEmp17[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.10.2 - Saida de Pessoal com Contrato Termo Certo e Incerto(Movimento de Saida)
	Aadd(aGravFun,{"F","1.10.2","0102"," "," "," "," ",aListEmp18[1][2],aListEmp18[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.10.2","0103"," "," "," "," ",aListEmp18[1][3],aListEmp18[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.10.2","0104"," "," "," "," ",aListEmp18[1][4],aListEmp18[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.10.2","0105"," "," "," "," ",aListEmp18[1][5],aListEmp18[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.10.2","0106"," "," "," "," ",aListEmp18[1][6],aListEmp18[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.10.2","0107"," "," "," "," ",aListEmp18[1][7],aListEmp18[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.10.2","0108"," "," "," "," ",aListEmp18[1][8],aListEmp18[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.10.3 - Saida de Outros Trabalhadores(Movimento de Saida)
	Aadd(aGravFun,{"F","1.10.3","0102"," "," "," "," ",aListEmp19[1][2],aListEmp19[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.10.3","0103"," "," "," "," ",aListEmp19[1][3],aListEmp19[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.10.3","0104"," "," "," "," ",aListEmp19[1][4],aListEmp19[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.10.3","0105"," "," "," "," ",aListEmp19[1][5],aListEmp19[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.10.3","0106"," "," "," "," ",aListEmp19[1][6],aListEmp19[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.10.3","0107"," "," "," "," ",aListEmp19[1][7],aListEmp19[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.10.3","0108"," "," "," "," ",aListEmp19[1][8],aListEmp19[2][8],0,0})//Praticantes\Aprendizes
    //Item 1.11.1 - Iniciativa do empregado
    Aadd(aGravFun,{"F","1.11.01","0702"," ","","","",aListEmp20[1][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0703"," ","","","",aListEmp20[1][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0704"," ","","","",aListEmp20[1][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0705"," ","","","",aListEmp20[1][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0706"," ","","","",aListEmp20[1][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0707"," ","","","",aListEmp20[1][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.01","0708"," ","","","",aListEmp20[1][8],0,0,0})

	//Item 1.11.2 - Mutuo acordo
	Aadd(aGravFun,{"F","1.11.02","0702"," ","","","",aListEmp20[2][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0703"," ","","","",aListEmp20[2][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0704"," ","","","",aListEmp20[2][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0705"," ","","","",aListEmp20[2][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0706"," ","","","",aListEmp20[2][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0707"," ","","","",aListEmp20[2][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.02","0708"," ","","","",aListEmp20[2][8],0,0,0})
	//Item 1.11.3 - iniciativa da Empresa
	Aadd(aGravFun,{"F","1.11.03","0702"," ","","","",aListEmp20[3][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0703"," ","","","",aListEmp20[3][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0704"," ","","","",aListEmp20[3][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0705"," ","","","",aListEmp20[3][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0706"," ","","","",aListEmp20[3][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0707"," ","","","",aListEmp20[3][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.03","0708"," ","","","",aListEmp20[3][8],0,0,0})
	//Item 1.11.4 - Despedimento(Coletivo)
	Aadd(aGravFun,{"F","1.11.04","0702"," ","","","",aListEmp20[4][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0703"," ","","","",aListEmp20[4][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0704"," ","","","",aListEmp20[4][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0705"," ","","","",aListEmp20[4][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0706"," ","","","",aListEmp20[4][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0707"," ","","","",aListEmp20[4][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.04","0708"," ","","","",aListEmp20[4][8],0,0,0})
	//Item 1.11.5 - Despedimento Artigo 26
	Aadd(aGravFun,{"F","1.11.05","0702"," ","","","",aListEmp20[5][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0703"," ","","","",aListEmp20[5][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0704"," ","","","",aListEmp20[5][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0705"," ","","","",aListEmp20[5][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0706"," ","","","",aListEmp20[5][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0707"," ","","","",aListEmp20[5][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.05","0708"," ","","","",aListEmp20[5][8],0,0,0})
	//Item 1.11.6 - Reforma por invalidez
	Aadd(aGravFun,{"F","1.11.06","0702"," ","","","",aListEmp20[6][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0703"," ","","","",aListEmp20[6][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0704"," ","","","",aListEmp20[6][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0705"," ","","","",aListEmp20[6][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0706"," ","","","",aListEmp20[6][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0707"," ","","","",aListEmp20[6][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.06","0708"," ","","","",aListEmp20[6][8],0,0,0})
	//Item 1.11.7 - Reforma por velhice                                   
	Aadd(aGravFun,{"F","1.11.07","0702"," ","","","",aListEmp20[7][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0703"," ","","","",aListEmp20[7][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0704"," ","","","",aListEmp20[7][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0705"," ","","","",aListEmp20[7][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0706"," ","","","",aListEmp20[7][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0707"," ","","","",aListEmp20[7][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.07","0708"," ","","","",aListEmp20[7][8],0,0,0})
	//Item 1.11.8 - reforma Antecipada
	Aadd(aGravFun,{"F","1.11.08","0702"," ","","","",aListEmp20[8][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0703"," ","","","",aListEmp20[8][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0704"," ","","","",aListEmp20[8][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0705"," ","","","",aListEmp20[8][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0706"," ","","","",aListEmp20[8][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0707"," ","","","",aListEmp20[8][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.08","0708"," ","","","",aListEmp20[8][8],0,0,0})
	//Item 1.11.9 - Pre-reforma	Aadd(aGravFun,{"F","1.11.09","0702"," ","","","",aListEmp20[9][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0703"," ","","","",aListEmp20[9][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0704"," ","","","",aListEmp20[9][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0705"," ","","","",aListEmp20[9][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0706"," ","","","",aListEmp20[9][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0707"," ","","","",aListEmp20[9][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.09","0708"," ","","","",aListEmp20[9][8],0,0,0})
	//Item 1.11.10- Falecimento
	Aadd(aGravFun,{"F","1.11.10","0702"," ","","","",aListEmp20[10][2],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0703"," ","","","",aListEmp20[10][3],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0704"," ","","","",aListEmp20[10][4],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0705"," ","","","",aListEmp20[10][5],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0706"," ","","","",aListEmp20[10][6],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0707"," ","","","",aListEmp20[10][7],0,0,0})
	Aadd(aGravFun,{"F","1.11.10","0708"," ","","","",aListEmp20[10][8],0,0,0})
    //Item 1.11.11 - Total
	//Item 1.12.1 - Cessacao do Contrato a Termo Certo
	Aadd(aGravFun,{"F","1.12.01","0702"," "," ","","",aListEmp21[1][2],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0703"," "," ","","",aListEmp21[1][3],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0704"," "," ","","",aListEmp21[1][4],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0705"," "," ","","",aListEmp21[1][5],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0706"," "," ","","",aListEmp21[1][6],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0707"," "," ","","",aListEmp21[1][7],0,0,0})
	Aadd(aGravFun,{"F","1.12.01","0708"," "," ","","",aListEmp21[1][8],0,0,0})
	//Item 1.12.2 - Cessacao do Contrato a Termo InCerto
	Aadd(aGravFun,{"F","1.12.02","0702"," "," ","","",aListEmp21[2][2],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0703"," "," ","","",aListEmp21[2][3],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0704"," "," ","","",aListEmp21[2][4],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0705"," "," ","","",aListEmp21[2][5],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0706"," "," ","","",aListEmp21[2][6],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0707"," "," ","","",aListEmp21[2][7],0,0,0})
	Aadd(aGravFun,{"F","1.12.02","0708"," "," ","","",aListEmp21[2][8],0,0,0})
	//Item 1.12.3 - Antecipacao da cessacao a Termo Certo
	Aadd(aGravFun,{"F","1.12.03","0702"," "," ","","",aListEmp21[3][2],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0703"," "," ","","",aListEmp21[3][3],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0704"," "," ","","",aListEmp21[3][4],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0705"," "," ","","",aListEmp21[3][5],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0706"," "," ","","",aListEmp21[3][6],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0707"," "," ","","",aListEmp21[3][7],0,0,0})
	Aadd(aGravFun,{"F","1.12.03","0708"," "," ","","",aListEmp21[3][8],0,0,0})
	//Item 1.12.4 - Antecipacao da cessacao a Termo InCerto
	Aadd(aGravFun,{"F","1.12.04","0702"," "," ","","",aListEmp21[4][2],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0703"," "," ","","",aListEmp21[4][3],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0704"," "," ","","",aListEmp21[4][4],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0705"," "," ","","",aListEmp21[4][5],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0706"," "," ","","",aListEmp21[4][6],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0707"," "," ","","",aListEmp21[4][7],0,0,0})
	Aadd(aGravFun,{"F","1.12.04","0708"," "," ","","",aListEmp21[4][8],0,0,0})
	//Item 1.12.5 - Total
	Aadd(aGravFun,{"F","1.12.05","0702"," "," ","","",aListEmp21[5][2],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0703"," "," ","","",aListEmp21[5][3],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0704"," "," ","","",aListEmp21[5][4],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0705"," "," ","","",aListEmp21[5][5],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0706"," "," ","","",aListEmp21[5][6],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0707"," "," ","","",aListEmp21[5][7],0,0,0})
	Aadd(aGravFun,{"F","1.12.05","0708"," "," ","","",aListEmp21[5][8],0,0,0})
	//Item 1.13 - Outros motivos de saida do pessoal
	Aadd(aGravFun,{"F","1.13","0702"," "," "," ","",aListEmp22[1][2],0,0,0})
	Aadd(aGravFun,{"F","1.13","0703"," "," "," ","",aListEmp22[1][3],0,0,0})
	Aadd(aGravFun,{"F","1.13","0704"," "," "," ","",aListEmp22[1][4],0,0,0})
	Aadd(aGravFun,{"F","1.13","0705"," "," "," ","",aListEmp22[1][5],0,0,0})
	Aadd(aGravFun,{"F","1.13","0706"," "," "," ","",aListEmp22[1][6],0,0,0})
	Aadd(aGravFun,{"F","1.13","0707"," "," "," ","",aListEmp22[1][7],0,0,0})
	Aadd(aGravFun,{"F","1.13","0708"," "," "," ","",aListEmp22[1][8],0,0,0})
    //Item 1.14 - Posto de Trabalho
    nCntReg:=0
    aListEmp23:=oGetProf:aCols
    For nCnt:=1 To Len(aListEmp23)                            
		If !aListEmp23[nCnt][3]    
			nCntReg++
			Aadd(aGravFun,{"F","1.14",StrZero(nCntReg,4),aListEmp23[nCnt][1]," "," "," ",aListEmp23[nCnt][2],0,0,0})
		Endif
	Next      
	If nCntReg<9
	    For nCnt:=1 To 9-nCntReg                            
			Aadd(aGravFun,{"F","1.14",StrZero(nCntReg+nCnt,4),Space(60)," "," "," ",0,0,0,0})
		Next      
	Endif
	//Item 1.15.1 - Antiguidade(Promocoes)   
	Aadd(aGravFun,{"F","1.15.1","0102"," "," "," "," ",aListEmp24[1][2],aListEmp24[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.15.1","0103"," "," "," "," ",aListEmp24[1][3],aListEmp24[2][3],0,0})//Quadro Medios        
	Aadd(aGravFun,{"F","1.15.1","0104"," "," "," "," ",aListEmp24[1][4],aListEmp24[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.15.1","0105"," "," "," "," ",aListEmp24[1][5],aListEmp24[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.15.1","0106"," "," "," "," ",aListEmp24[1][6],aListEmp24[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.15.1","0107"," "," "," "," ",aListEmp24[1][7],aListEmp24[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.15.1","0108"," "," "," "," ",aListEmp24[1][8],aListEmp24[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.15.2 - Merito(Promocoes)
	Aadd(aGravFun,{"F","1.15.2","0102"," "," "," "," ",aListEmp25[1][2],aListEmp25[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.15.2","0103"," "," "," "," ",aListEmp25[1][3],aListEmp25[2][3],0,0})//Quadro Medios        
	Aadd(aGravFun,{"F","1.15.2","0104"," "," "," "," ",aListEmp25[1][4],aListEmp25[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.15.2","0105"," "," "," "," ",aListEmp25[1][5],aListEmp25[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.15.2","0106"," "," "," "," ",aListEmp25[1][6],aListEmp25[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.15.2","0107"," "," "," "," ",aListEmp25[1][7],aListEmp25[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.15.2","0108"," "," "," "," ",aListEmp25[1][8],aListEmp25[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.15.3 - Outros(Promocoes)
	Aadd(aGravFun,{"F","1.15.3","0102"," "," "," "," ",aListEmp26[1][2],aListEmp26[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.15.3","0103"," "," "," "," ",aListEmp26[1][3],aListEmp26[2][3],0,0})//Quadro Medios        
	Aadd(aGravFun,{"F","1.15.3","0104"," "," "," "," ",aListEmp26[1][4],aListEmp26[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.15.3","0105"," "," "," "," ",aListEmp26[1][5],aListEmp26[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.15.3","0106"," "," "," "," ",aListEmp26[1][6],aListEmp26[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.15.3","0107"," "," "," "," ",aListEmp26[1][7],aListEmp26[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.15.3","0108"," "," "," "," ",aListEmp26[1][8],aListEmp26[2][8],0,0})//Praticantes\Aprendizes 
	//Item 1.15.4 - Total
	Aadd(aGravFun,{"F","1.15.4","0102"," "," "," "," ",aListEmp27[1][2],aListEmp27[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.15.4","0103"," "," "," "," ",aListEmp27[1][3],aListEmp27[2][3],0,0})//Quadro Medios        
	Aadd(aGravFun,{"F","1.15.4","0104"," "," "," "," ",aListEmp27[1][4],aListEmp27[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.15.4","0105"," "," "," "," ",aListEmp27[1][5],aListEmp27[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.15.4","0106"," "," "," "," ",aListEmp27[1][6],aListEmp27[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.15.4","0107"," "," "," "," ",aListEmp27[1][7],aListEmp27[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.15.4","0108"," "," "," "," ",aListEmp27[1][8],aListEmp27[2][8],0,0})//Praticantes\Aprendizes 
	//Item 1.16 - RECONVERSOES/RECLASSIFICACOES
	Aadd(aGravFun,{"F","1.16","0102"," "," "," "," ",aListEmp28[1][2],aListEmp28[2][2],0,0})//Quadro Superiores
	Aadd(aGravFun,{"F","1.16","0103"," "," "," "," ",aListEmp28[1][3],aListEmp28[2][3],0,0})//Quadro Medios
	Aadd(aGravFun,{"F","1.16","0104"," "," "," "," ",aListEmp28[1][4],aListEmp28[2][4],0,0})//Quadro Intermediarios
	Aadd(aGravFun,{"F","1.16","0105"," "," "," "," ",aListEmp28[1][5],aListEmp28[2][5],0,0})//Profissionais altamente qualificados e qualificados
	Aadd(aGravFun,{"F","1.16","0106"," "," "," "," ",aListEmp28[1][6],aListEmp28[2][6],0,0})//Profissionais semiqualificados
	Aadd(aGravFun,{"F","1.16","0107"," "," "," "," ",aListEmp28[1][7],aListEmp28[2][7],0,0})//Profissionais nao qualificados
	Aadd(aGravFun,{"F","1.16","0108"," "," "," "," ",aListEmp28[1][8],aListEmp28[2][8],0,0})//Praticantes\Aprendizes
	//Item 1.17.1 - PNT Periodo Normal de Trabalho
	nCnt:=0
    nCntReg:=0
    aListEmp29:=oGetPNT:aCols
    For nCnt:=1 To Len(aListEmp29)                            
		If !aListEmp29[nCnt][3]    
			nCntReg++
			Aadd(aGravFun,{"F","1.17.1",StrZero(nCntReg,4)," ",aListEmp29[nCnt][1]," "," ",aListEmp29[nCnt][2],0,0,0})
		Endif
	Next      
	If nCntReg<12
	    For nCnt:=1 To 12-nCntReg                            
			Aadd(aGravFun,{"F","1.17.1",StrZero(nCntReg+nCnt,4)," ",Space(6)," "," ",0,0,0,0})
		Next      
	Endif
	//Item 1.17.2 - Tipos de horario predominantes durante o ano 
		Aadd(aGravFun,{"F","1.17.2","0001"," "," "," "," ",nHNorFix,0,0,0})
		//Horario Flexivel        
		Aadd(aGravFun,{"F","1.17.2","0002"," "," "," "," ",nHNorFlex,0,0,0})
		//Horario de Turno(Fixo e/ou rotativo)
		Aadd(aGravFun,{"F","1.17.2","0003"," "," "," "," ",nHTurno,0,0,0})
		//Horario irregular e/ou movel
		Aadd(aGravFun,{"F","1.17.2","0004"," "," "," "," ",nHIrreg,0,0,0})
		//Horario reduzido
		Aadd(aGravFun,{"F","1.17.2","0005"," "," "," "," ",nHReduz,0,0,0})		
		//insencao de horario     
		Aadd(aGravFun,{"F","1.17.2","0006"," "," "," "," ",nHIsencao,0,0,0})
		//outros                                            
		Aadd(aGravFun,{"F","1.17.2","0007"," "," "," "," ",nHOutros,0,0,0})		
	//Item 1.17.3 - Potencia Maxima Anual(horas trabalhaveis)            
	Aadd(aGravFun,{"F","1.17.3"," "," "," "," "," ",nHMaxAnual,0,0,0})
	//Item 1.17.4 - Total de Horas Efectivamente Trabalhadas
	Aadd(aGravFun,{"F","1.17.4"," "," "," "," "," ",nHEfecTrab,0,0,0})
	//TRABALHO SUPLEMENTAR/HORAS EXTRAORDINARIAS
	Aadd(aGravFun,{"F"  ,"1.17.5.1"  ," "," "," ","" ," ",aListEmp30[1][2],aListEmp30[2][2],0,0})//Em dias Uteis   
	Aadd(aGravFun,{"F"  ,"1.17.5.2"  ," "," "," " ,"" ," ",aListEmp31[1][2],aListEmp31[2][2],0,0})//Em dia de descanso complementar e feriado
	Aadd(aGravFun,{"F"  ,"1.17.5.3"  ," "," "," ","" ," ",aListEmp32[1][2],aListEmp32[2][2],0,0})//Em dia de descanso obrigatorio     
	//AUSENCIAS AO TRABALHO
	Aadd(aGravFun,{"F"  ,"1.18.1"  ," "," "," ","" ," ",aListEmp33[1][2],aListEmp33[2][2],aListEmp33[1][3],aListEmp33[2][3]})//Por acidente de trabalho (Ausencias ao Trabalho)
	Aadd(aGravFun,{"F"  ,"1.18.2"  ," "," "," ","" ," ",aListEmp34[1][2],aListEmp34[2][2],aListEmp34[1][3],aListEmp34[2][3]})//Por Doenca(Total)  
	Aadd(aGravFun,{"F"  ,"1.18.2.1"," "," "," ","" ," ",aListEmp35[1][2],aListEmp35[2][2],aListEmp35[1][3],aListEmp35[2][3]})//Por Doencas Profissionais 
	Aadd(aGravFun,{"F"  ,"1.18.3"  ," "," "," ","" ," ",aListEmp36[1][2],aListEmp36[2][2],aListEmp36[1][3],aListEmp36[2][3]})//Por suspensoes disciplinares   				
	Aadd(aGravFun,{"F"  ,"1.18.4"  ," "," "," ","" ," ",aListEmp37[1][2],aListEmp37[2][2],aListEmp37[1][3],aListEmp37[2][3]})//Por assistencia inadiavel   
	Aadd(aGravFun,{"F"  ,"1.18.5"  ," "," "," ","" ," ",aListEmp38[1][2],aListEmp38[2][2],aListEmp38[1][3],aListEmp38[2][3]})//Por Maternidade/Paternidade    
	Aadd(aGravFun,{"F"  ,"1.18.6"  ," "," "," ","" ," ",aListEmp39[1][2],aListEmp39[2][2],aListEmp39[1][3],aListEmp39[2][3]})//Por outras causas
	Aadd(aGravFun,{"F"  ,"1.18.7"  ," "," "," ","" ," ",aListEmp40[1][2],aListEmp40[2][2],aListEmp40[1][3],aListEmp40[2][3]})//Total de Ausencias(Remuneradas e nao remuneradas)
	Aadd(aGravFun,{"F"  ,"1.18.7.1"," "," "," ","" ," ",aListEmp41[1][2],aListEmp41[2][2],aListEmp41[1][3],aListEmp41[2][3]})//Por Ausencia Remuneradas				
	Aadd(aGravFun,{"F"  ,"1.18.7.2"," "," "," ","" ," ",aListEmp42[1][2],aListEmp42[2][2],aListEmp42[1][3],aListEmp42[2][3]})//Por Ausencia nao Remuneradas
    //HORAS NAO TRABALHADAS
	Aadd(aGravFun,{"F"  ,"1.19.1"," "," "," ","" ," ",aListEmp43[1][2],aListEmp43[2][2],0,0})//Por formacao profissional
	Aadd(aGravFun,{"F"  ,"1.19.2"," "," "," ","" ," ",aListEmp44[1][2],aListEmp44[2][2],0,0})//Por reducao legal da atividade
	Aadd(aGravFun,{"F"  ,"1.19.3"," "," "," ","" ," ",aListEmp45[1][2],aListEmp45[2][2],0,0})//Por desemprego interno
	Aadd(aGravFun,{"F"  ,"1.19.4"," "," "," ","" ," ",aListEmp46[1][2],aListEmp46[2][2],0,0})//Por Descanso suplementar 
	Aadd(aGravFun,{"F"  ,"1.19.5"," "," "," ","" ," ",aListEmp47[1][2],aListEmp47[2][2],0,0})//Por Greves/paralizacoes
	MsgRun(STR0135,STR0140, {||GravBS(aGravFun,cFilEmp,cAnoEmp," ")})  
Endif
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥BalSocCus()≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Balanco Social-Custo Pessoal                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function BalSocCus(cFilEmp,cAnoEmp)
Local aGravCus:={}
Local nSalDir1	 := 0,nSalDir2	 := 0,nSalBas1	 := 0,nSalBas2	 := 0
Local nSubReg1	 := 0,nSubReg2	 := 0,nSubIrr1	 := 0,nSubIrr2	 := 0
Local nPagGen1	 := 0,nPagGen2	 := 0,nEncarg1	 := 0,nEnCarg2	 := 0
Local nCusSoc1	 := 0,nCusSoc2	 := 0,nCusFor1	 := 0,nCusFor2	 := 0
Local nOCustP1	 := 0,nOCustP2	 := 0,nTotal1	 := 0,nTotal2	 := 0
Local nSalLiq	 := 0,nSalInt	 := 0,nOpc		 := 0	
Local oSalDir,oSalDir2,oSalBas1,oSalBas2,oSubReg1,oSubReg2,oSubIrr1,oSubIrr2,oPagGen1
Local oPagGen2,oEncarg1,oEncarg2,oCusSoc1,oCusSoc2,oCusFor1,oCusFor2,oOCust1,oOCust2
Local oTotal1,oTotal2,oSalLiq,oSalInt
Private oDlg3
//==============================================================================================================================================
//==================================Processamento dos dados Custo Social do Balanco Social===========================================================                                                                              
//==============================================================================================================================================
cQryCUS:=" SELECT RGN_ITEM,RGN_VLR1,RGN_VLR2"
cQryCUS+=" FROM "+RetSqlName("RGN")+" RGN "
cQryCUS+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryCUS+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryCUS+=" AND RGN_PASTA = 'C' "
cQryCUS+=" AND D_E_L_E_T_='' "  

cQryCUS := ChangeQuery(cQryCUS)

If Select("TRBCUS")>0
	DbSelectArea("TRBCUS")
	TRBCUS->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCUS),"TRBCUS",.F.,.T.)
If TRBCUS->(!Eof())
	Do While TRBCUS->(!Eof())
		If Alltrim(TRBCUS->RGN_ITEM)=="2.1" 
			nSalDir1:=TRBCUS->RGN_VLR1
			nSalDir2:=TRBCUS->RGN_VLR2 
			nTotal1+=nSalDir1
			nTotal2+=nSalDir2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.1.1"   
			nSalBas1:=TRBCUS->RGN_VLR1
			nSalBas2:=TRBCUS->RGN_VLR2
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.1.2"   
			nSubReg1:=TRBCUS->RGN_VLR1
			nSubReg2:=TRBCUS->RGN_VLR2
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.2"     
			nSubIrr1:=TRBCUS->RGN_VLR1
			nSubIrr2:=TRBCUS->RGN_VLR2
			nTotal1+=nSubIrr1
			nTotal2+=nSubirr2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.3"     
			nPagGen1:=TRBCUS->RGN_VLR1
			nPagGen2:=TRBCUS->RGN_VLR2
			nTotal1+=nPagGen1
			nTotal2+=nPagGen2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.4"     
			nEncarg1:=TRBCUS->RGN_VLR1
			nEncarg2:=TRBCUS->RGN_VLR2
			nTotal1+=nEncarg1
			nTotal2+=nEncarg2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.5"  
			nCusSoc1:=TRBCUS->RGN_VLR1
			nCusSoc2:=TRBCUS->RGN_VLR2
			nTotal1+=nCusSoc1
			nTotal2+=nCusSoc2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.6"     
			nCusFor1:=TRBCUS->RGN_VLR1
			nCusFor2:=TRBCUS->RGN_VLR2
			nTotal1+=nCusFor1
			nTotal2+=nCusFor2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.7"     
			nOCustP1:=TRBCUS->RGN_VLR1
			nOCustP2:=TRBCUS->RGN_VLR2
			nTotal1+=nOCustP1
			nTotal2+=nOCustP2			
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.9"
			nSalLiq:=TRBCUS->RGN_VLR1
		ElseIf Alltrim(TRBCUS->RGN_ITEM)=="2.10"
			nSalInt:=TRBCUS->RGN_VLR1
		Endif      
		TRBCUS->(DbSkip())
    End
Endif  
//==============================================================================================================================================
//==================================Layout dos dados Custo Social do Balanco Social===========================================================                                                                              
//==============================================================================================================================================

DEFINE MSDIALOG oDlg3 TITLE STR0033 FROM 184,216 TO 563,846 PIXEL//"Custos com Pessoal

	// Cria as Groups do Sistema
	@  000,001 TO  190,316 LABEL "" PIXEL OF oDlg3
	@  006,003 TO  147,165 LABEL "" PIXEL OF oDlg3
	@  006,165 TO  018,314 LABEL "" PIXEL OF oDlg3
	@  020,165 TO  032,240 LABEL "" PIXEL OF oDlg3
	@  020,243 TO  032,314 LABEL "" PIXEL OF oDlg3
	@  032,165 TO  147,240 LABEL "" PIXEL OF oDlg3
	@  032,243 TO  147,314 LABEL "" PIXEL OF oDlg3
	@  147,003 TO  184,165 LABEL "" PIXEL OF oDlg3

	@  010,220 Say STR0221			 												Size  040,007   PIXEL OF oDlg3//"Valor em Contos"
	@  023,182 Say STR0222 			 												Size  037,007   PIXEL OF oDlg3//"Orgaos Sociais" 
	@  023,248 Say STR0223					 										Size  061,007   PIXEL OF oDlg3//"Restantes Trabalhadores"
	@  040,015 Say STR0224			 												Size  036,008   PIXEL OF oDlg3//"Salario Direto" 
	@  040,175 MsGet oSalDir1 Var nSalDir1  Picture "@E 999,999,999.99"	When .f. 	Size  060,009   PIXEL OF oDlg3
	@  040,250 MsGet oSalDir2 Var nSalDir2  Picture "@E 999,999,999.99"	When .f. 	Size  060,009   PIXEL OF oDlg3
	@  050,015 Say STR0225															Size  031,008   PIXEL OF oDlg3//"Salario Base" 
	@  050,175 MsGet oSalBas1 Var nSalBas1  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  050,250 MsGet oSAlBas2 Var nSalBas2  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  060,015 Say STR0226						 									Size  130,008   PIXEL OF oDlg3//Subsidios e premios regulares
	@  060,175 MsGet oSubReg1 Var nSubReg1  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  060,250 MsGet oSubReg2 Var nSubReg2  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  070,015 Say STR0227							 								Size  130,008   PIXEL OF oDlg3//"Subsidios e premios irregulares"
	@  070,175 MsGet oSubIrr1 Var nSubIrr1  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  070,250 MsGet oSubIrr2 Var nSubIrr2 	Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  080,015 Say STR0228															Size  130,008   PIXEL OF oDlg3//"Pagamentos em Generos"
	@  080,175 MsGet oPagGen1 Var nPagGen1 	Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  080,250 MsGet oPagGen2 Var nPagGen2  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  090,015 Say STR0229															Size  130,008   PIXEL OF oDlg3//"Encargos Legais, convencionais e facultativos"
	@  090,175 MsGet oEncarg1 Var nEncarg1  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  090,250 MsGet oEncarg2 Var nEncarg2  Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  100,015 Say STR0230															Size  130,008   PIXEL OF oDlg3//"Outros custos de caracter social"
	@  100,175 MsGet oCusSoc1 Var nCusSoc1 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  100,250 MsGet oCusSoc2 Var nCusSoc2 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  110,015 Say STR0231							 								Size  130,008   PIXEL OF oDlg3//"Custos com formacao profissional"
	@  110,175 MsGet oCusFor1 Var nCusFor1 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  110,250 MsGet oCusFor2 Var nCusFor2 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  120,015 Say STR0232						 					   				Size  130,008   PIXEL OF oDlg3//"Outros custos com o pessoal"
	@  120,175 MsGet oOCustP1 Var nOCustP1 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  120,250 MsGet oOCustP2 Var nOCustP2 Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  130,015 Say STR0048 															Size  014,008   PIXEL OF oDlg3//total
	@  130,175 MsGet oTotal1 Var nTotal1 Picture "@E 999,999,999.99" When .f.		Size  060,009   PIXEL OF oDlg3
	@  130,250 MsGet oTotal2 Var nTotal2 Picture "@E 999,999,999.99" When .f.		Size  060,009   PIXEL OF oDlg3
	@  155,015 Say STR0233 															Size  073,008   PIXEL OF oDlg3//"Leque Salarial Liquido          = " 
	@  155,090 MsGet oSalLiq Var nSalLiq Picture "@E 999,999,999.99"				Size  060,009   PIXEL OF oDlg3
	@  170,015 Say STR0234							 								Size  072,008   PIXEL OF oDlg3//"Leque Salarial Interpretativo ="
	@  170,090 MsGet oSalInt Var nSalInt Picture "@E 999,999,999.99"				Size  060,009 	PIXEL OF oDlg3
	DEFINE SBUTTON FROM 160, 230 TYPE 1 ACTION (nOpc:=1,oDlg3:End()) ENABLE OF oDlg3
	DEFINE SBUTTON FROM 160, 276 TYPE 2 ACTION (oDlg3:End()) ENABLE OF oDlg3

ACTIVATE MSDIALOG oDlg3 CENTERED 
//==============================================================================================================================================
//==================================Gravacao dos dados Custo Social do Balanco Social===========================================================                                                                              
//==============================================================================================================================================
If nOpc==1       
	aGravCus:={}
	//             Pasta,Item     ,SubItem ,Qtd.Masc.,Qtd.Fem.,Profis.,pnthrs,local,cod.doe,qtd1   ,Qtd2   ,Vlr1    ,Vlr2
	Aadd(aGravCus,{"C"  ,"2.1"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSalDir1,nSAlDir2})//Salario Direto
	Aadd(aGravCus,{"C"  ,"2.1.1"  ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSalBas1,nSAlBas2})//Salario Base
	Aadd(aGravCus,{"C"  ,"2.1.2"  ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSubReg1,nSubReg2})//Subsidio regular
	Aadd(aGravCus,{"C"  ,"2.2"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSubIrr1,nSubIrr2})//SubSidio Irregular
	Aadd(aGravCus,{"C"  ,"2.3"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nPagGen1,nPagGen2})//Pagamento Genero
	Aadd(aGravCus,{"C"  ,"2.4"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nEncarg1,nEncarg2})//Encargos Legais
	Aadd(aGravCus,{"C"  ,"2.5"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nCusSoc1,nCusSoc2})//Outros Custos Sociais
	Aadd(aGravCus,{"C"  ,"2.6"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nCusFor1,nCusFor2})//Custo Formacao Prodissional
	Aadd(aGravCus,{"C"  ,"2.7"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nOCustP1,nOCustP2})//Outros Custos Pessoais
	Aadd(aGravCus,{"C"  ,"2.8"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nTotal1 ,nTotal2 })//Total
	Aadd(aGravCus,{"C"  ,"2.9"    ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSalLiq,0})//Salario Liquido
	Aadd(aGravCus,{"C"  ,"2.10"   ," "     , " "    ," "    ," "  ," "    ,0      ,0      ,nSalInt,0})//Salario Interpretativo
	MsgRun(STR0136,STR0140, {||GravBS(aGravCus,cFilEmp,cAnoEmp," ")})  
	
Endif
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥BalSocHS() ≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Balanco Social-Higiene e Seguranca                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function BalSocHS(cFilEmp,cAnoEmp)
Local nOpc	 := 0	
Local aPastaHS	 := {"3.1 a 3.2","3.3 a 3.7"}
Local aGravHS:={},aListHS1  := {}
Local nEditHS1 := 0,nEditHS2 := 0,nEditHS3 := 0,nEditHS4 := 0,nEditHS5 := 0,nEditHS6 := 0
Local nEditHS7 := 0,nEditHS8 := 0,nEditHS9 := 0,nEditHS10:= 0,nEditHS11:= 0,nEditHS12:= 0
Local nEditHS13:= 0,nEditHS14:= 0,nEditHS15:= 0,nEditHS16:= 0,nEditHS17:= 0,nEditHS18:= 0
Local nEditHS19:= 0,nEditHS20:= 0,nEditHS21:= 0,nEditHS22:= 0,nEditHS23:= 0,nEditHS24:= 0
Local nEditHS25:= 0,nEditHS26:= 0,nEditHS27:= 0,nEditHS28:= 0,nEditHS29:= 0,nEditHS30:= 0
Local nEditHS31:= 0,nEditHS32:= 0,nEditHS33:= 0,nEditHS34:= 0,nEditHS35:= 0,nEditHS36:= 0
Local nEditHS37:= 0,nEditHS38:=0, nLDoenca := 0,nCnt     := 0,nX       :=0  
Local oEditHS1,oEditHS2,oEditHS3,oEditHS4,oEditHS5,oEditHS6
Local oEditHS7,oEditHS8,oEditHS9,oEditHS10,oEditHS11,oEditHS12
Local oEditHS13,oEditHS14,oEditHS15,oEditHS16,oEditHS17,oEditHS18
Local oEditHS19,oEditHS20,oEditHS21,oEditHS22,oEditHS23,oEditHS24
Local oEditHS25,oEditHS26,oEditHS27,oEditHS28,oEditHS29,oEditHS30
Local oEditHS31,oEditHS32,oEditHS33,oEditHS34,oEditHS35,oEditHS36
Local oEditHS37,oEditHS38,oPastaHS,oListHS1            
Private oDlg6
//-----------------------------------------------------------------------------------------
//Doencas Profissionais
//-----------------------------------------------------------------------------------------   
aListHS1 := {}


//==============================================================================================================================================
//==================================Processando dados Higine e Seguranca Social do Balanco Social===============================================                                                                              
//==============================================================================================================================================
cQryHS:=" SELECT RGN_ITEM,RGN_SUBITE,RGN_DESCR,RGN_CODDOE,RGN_QTD1,RGN_VLR1"
cQryHS+=" FROM "+RetSqlName("RGN")+" RGN "
cQryHS+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryHS+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryHS+=" AND RGN_PASTA = 'H' "
cQryHS+=" AND D_E_L_E_T_='' "  
cQryHS+=" ORDER BY RGN_ITEM, RGN_SUBITE "
cQryHS := ChangeQuery(cQryHS)

If Select("TRBHS")>0
	DbSelectArea("TRBHS")
	TRBHS->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryHS),"TRBHS",.F.,.T.)
If TRBHS->(!Eof())
	Do While TRBHS->(!Eof())
		cItem:=Alltrim(TRBHS->RGN_ITEM)
		cSubItem:=Alltrim(TRBHS->RGN_SUBITE)
        If cItem=="3.1.2" .and. cSubItem=="0902"//N∞Acidentes com Baixa(1 a 3 dias de baixas)
          	nEditHS1:=TRBHS->RGN_QTD1
        ElseIf cItem=="3.1.3" .and. cSubItem=="0902"//N∞de dias perdidos com baixa(1 a 3 dias de baixas)
           	nEditHS2:=TRBHS->RGN_QTD1
	   	ElseIf cItem=="3.1.2" .and. cSubItem=="0907"//N∞Acidentes com Baixa(1 a 3 dias de baixas)
           	nEditHS3:=TRBHS->RGN_QTD1 
	    ElseIf cItem=="3.1.3" .and. cSubItem=="0907"//N∞de dias perdidos com baixa(1 a 3 dias de baixas)
           	nEditHS4:=TRBHS->RGN_QTD1 
	    ElseIf cItem=="3.1.2" .and. cSubItem=="0903"//N∞Acidentes com Baixa(4 a 30 dias de baixas)
           	nEditHS5:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.3" .and. cSubItem=="0903"//N∞de dias perdidos com baixa(4 a 30 dias de baixas)
           	nEditHS6:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.2" .and. cSubItem=="0908"//N∞Acidentes com Baixa(4 a 30 dias de baixas)
           	nEditHS7:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.3" .and. cSubItem=="0908"//N∞de dias perdidos com baixa(4 a 30 dias de baixas)
           	nEditHS8:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.4" .and. cSubItem=="0904"//N∞Acidentes com Baixa(mais de 30 dias de baixas)
           	nEditHS9:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.1" .and. cSubItem=="0904"//N∞de dias perdidos com baixa(mais de 30 dias de baixas)
           	nEditHS10:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.2" .and. cSubItem=="0909"//N∞Acidentes com Baixa(mais de 30 dias de baixas)
           	nEditHS11:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.3" .and. cSubItem=="0909"//N∞de dias perdidos com baixa(mais de 30 dias de baixas)
           	nEditHS12:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.4" .and. cSubItem=="0905"//N∞Total de acidentes(Mortais)
           	nEditHS13:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.5" .and. cSubItem=="0910"//N∞Total de acidentes(Mortais)
           	nEditHS14:=TRBHS->RGN_QTD1               
	    ElseIf cItem=="3.1.4"//N∞ de casos de incapacidade permanente declarados no ano
           	nEditHS21:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.4.1"//N∞ de casos de incapacidade permanente absoluta
           	nEditHS22:=TRBHS->RGN_QTD1
	    ElseIf cItem=="3.1.4.2"//N∞ de casos de incapacidade permanente parcial
           	nEditHS23:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.2"//Doencas Profissionais
			If !EMPTY(TRBHS->RGN_DESCR)
				Aadd(aListHS1,{TRBHS->RGN_DESCR,TRBHS->RGN_CODDOE,TRBHS->RGN_QTD1,.F.})
			Endif	
	    ElseIf cItem=="3.3.1.1"//Exames de Admissao
           	nEditHS24:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.3.1.2"//Exames Periodicos
           	nEditHS25:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.3.1.3"//Exames Ocasionais e Complementares
           	nEditHS26:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.3.1"//Total de Exames Efetuados
           	nEditHS27:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.3.2"//N∞ de visitas efetuadas aos postos de Trabalho
           	nEditHS28:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.3.3"//Desp.Medicina de Trabalho
           	nEditHS29:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.4.1"//Reunioes Anuais de Higiene e Seguranca(Comissoes de Higiene e seguranca)
           	nEditHS30:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.4.2"//Visitas aos Locais de Trabalho(Comissoes de Higiene e seguranca)
           	nEditHS31:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.5.1"//N∞ de Pessoas(Acoes de Segurancae Sensibilizacao de acidente de trabalho)
           	nEditHS32:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.6.1"//N∞de acoes desenvolvidas
           	nEditHS33:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.6.2"//N∞ de pessoas abrangidas pela acao
           	nEditHS34:=TRBHS->RGN_QTD1	        
	    ElseIf cItem=="3.7.1"//Encargos da Estrutura da Medicina de Trabalho e seguranca
           	nEditHS35:=TRBHS->RGN_VLR1	        
	    ElseIf cItem=="3.7.2"//Custos com equipamento de protecao
           	nEditHS36:=TRBHS->RGN_VLR1	        
	    ElseIf cItem=="3.7.3"//Custos com Formacao e Prevencao
           	nEditHS37:=TRBHS->RGN_VLR1	        
	    ElseIf cItem=="3.7.4"//Outros Custos
           	nEditHS38:=TRBHS->RGN_VLR1
        Endif
        TRBHS->(DbSkip())
	End
	//Totalizadores  
	nEditHS15:=nEditHS13
	nEditHS16:=nEditHS1+nEditHS5+nEditHS9
	nEditHS17:=nEditHS2+nEditHS6+nEditHS10
	nEditHS18:=nEditHS14
	nEditHS19:=nEditHS3+nEditHS7+nEditHS11
	nEditHS20:=nEditHS4+nEditHS8+nEditHS12
Endif	
//==============================================================================================================================================
//==================================Layout dados Higine e Seguranca Social do Balanco Social===============================================                                                                              
//==============================================================================================================================================
DEFINE MSDIALOG oDlg6 TITLE STR0034 FROM 178,181 TO 800,967 PIXEL//Higiene e Seguranca
	oPastaHS	:= TFolder():New(000,000,aPastaHS,{},oDlg6,,,,.T.,.F.,392,296,)
	//========================================================================================================
	//Higiene e seguranca - Parte 1
	//========================================================================================================	
	
	@ 005,005 TO  180,380 LABEL STR0235						 																	 				 PIXEL OF oPastaHS:aDialogs[1]//Acidentes de Trabalho
	@ 020,124 Say STR0236																											Size 100,008 PIXEL OF oPastaHS:aDialogs[1]//No Local de Trabalho 
	@ 020,291 Say STR0237   																										Size 100,008 PIXEL OF oPastaHS:aDialogs[1]//In Itinere 
	@ 030,079 Say Replicate("_",140)					 																			Size 140,008 PIXEL OF oPastaHS:aDialogs[1]
	@ 030,230 Say Replicate("_",145)				 										   										Size 140,008 PIXEL OF oPastaHS:aDialogs[1]
	@ 040,079 Say STR0238																		  									Size 046,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ Total Acidentes
	@ 040,128 Say STR0239 																 					   						Size 040,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ acidentes Bx
	@ 040,177 Say STR0240				 						   					 												Size 048,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ dias perdidos Bx
	@ 040,232 Say STR0238 																											Size 046,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ Total Acidentes
	@ 040,281 Say STR0239 										   																	Size 040,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ acidentes Bx
	@ 040,330 Say STR0240 																											Size 048,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ dias perdidos Bx
	
	@ 050,010 Say STR0241 																											Size 046,008 PIXEL OF oPastaHS:aDialogs[1]//1 a 3 dias de baixa
	@ 050,128 MsGet oEditHS1  Var nEditHS1 	Valid(nEditHS16:=nEditHS1+nEditHS5+nEditHS9 ,oEditHS16:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 050,177 MsGet oEditHS2  Var nEditHS2 	Valid(nEditHS17:=nEditHS2+nEditHS6+nEditHS10,oEditHS17:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 050,281 MsGet oEditHS3  Var nEditHS3  Valid(nEditHS19:=nEditHS3+nEditHS7+nEditHS11,oEditHS19:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 050,330 MsGet oEditHS4  Var nEditHS4	Valid(nEditHS20:=nEditHS4+nEditHS8+nEditHS12,oEditHS20:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	
	@ 060,010 Say STR0242				 																							Size 049,008 PIXEL OF oPastaHS:aDialogs[1]//4 a 30 dias de baixa
	@ 060,128 MsGet oEditHS5  Var nEditHS5 	Valid(nEditHS16:=nEditHS1+nEditHS5+nEditHS9 ,oEditHS16:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 060,177 MsGet oEditHS6  Var nEditHS6 	Valid(nEditHS17:=nEditHS2+nEditHS6+nEditHS10,oEditHS17:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 060,281 MsGet oEditHS7  Var nEditHS7  Valid(nEditHS19:=nEditHS3+nEditHS7+nEditHS11,oEditHS19:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 060,330 MsGet oEditHS8  Var nEditHS8  Valid(nEditHS20:=nEditHS4+nEditHS8+nEditHS12,oEditHS20:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	
	
	@ 070,010 Say STR0243 																					   						Size 060,008 PIXEL OF oPastaHS:aDialogs[1]//Mais de 30 dias de Baixa
	@ 070,128 MsGet oEditHS9  Var nEditHS9  Valid(nEditHS16:=nEditHS1+nEditHS5+nEditHS9 ,oEditHS16:Refresh()) Picture "@E 999,999" 	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 070,177 MsGet oEditHS10 Var nEditHS10 Valid(nEditHS17:=nEditHS2+nEditHS6+nEditHS10,oEditHS17:Refresh()) Picture "@E 999,999" 	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 070,281 MsGet oEditHS11 Var nEditHS11 Picture "@E 999,999"																	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 070,330 MsGet oEditHS12 Var nEditHS12 Valid(nEditHS20:=nEditHS4+nEditHS8+nEditHS12,oEditHS20:Refresh()) Picture "@E 999,999"	Size 040,009 PIXEL OF oPastaHS:aDialogs[1]

	@ 080,010 Say STR0244 								   																			Size 019,008 PIXEL OF oPastaHS:aDialogs[1]//Mortais
	@ 080,079 MsGet oEditHS13 Var nEditHS13 Valid(nEditHS15:=nEditHS13,oEditHS15:Refresh())Picture "@E 999,999"	 					Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 080,232 MsGet oEditHS14 Var nEditHS14 Valid(nEditHS18:=nEditHS14,oEditHS18:Refresh())Picture "@E 999,999"  					Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	
	@ 090,010 Say Replicate("_",340) 										 														Size 360,008 PIXEL OF oPastaHS:aDialogs[1]
	
	@ 100,010 Say STR0048													 														Size 014,008 PIXEL OF oPastaHS:aDialogs[1]//Total
	@ 100,079 MsGet oEditHS15 Var nEditHS15 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]//Mortais
	@ 100,128 MsGet oEditHS16 Var nEditHS16 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 100,177 MsGet oEditHS17 Var nEditHS17 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 100,232 MsGet oEditHS18 Var nEditHS18 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]//Mortasis
	@ 100,281 MsGet oEditHS19 Var nEditHS19 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 100,330 MsGet oEditHS20 Var nEditHS20 Picture "@E 999,999"	When .F. 														Size 040,009 PIXEL OF oPastaHS:aDialogs[1]
	
	
	
	@ 130,010 Say STR0245																											Size 160,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ de casos de incapacidade permanente absoluta
	@ 130,177 MsGet oEditHS21 Var nEditHS21 Valid(nEditHS23:=nEditHS21+nEditHS22,oEditHS23:Refresh()) Picture "@E 999,999"			Size 060,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 140,010 Say STR0246 																											Size 160,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ de casos de incapacidade permanente parcial
	@ 140,177 MsGet oEditHS22 Var nEditHS22 Valid(nEditHS23:=nEditHS21+nEditHS22,oEditHS23:Refresh()) Picture "@E 999,999"			Size 060,009 PIXEL OF oPastaHS:aDialogs[1]
	@ 150,010 Say Replicate("_",340)				 																				Size 360,008 PIXEL OF oPastaHS:aDialogs[1]
	@ 160,010 Say STR0247																											Size 160,008 PIXEL OF oPastaHS:aDialogs[1]//N∞ de casos de incapacidade permanente declarados no ano
	@ 160,177 MsGet oEditHS23 Var nEditHS23 Picture "@E 999,999"	When .F. 														Size 060,009 PIXEL OF oPastaHS:aDialogs[1]
	
	
	@ 190,005 TO  260,380 LABEL "" PIXEL OF oPastaHS:aDialogs[1]
	
	aHead:={}
	aCpoGDa:={"RGN_DESCR","RGN_CODDOE","RGN_QTD1"}
	DbSelectArea("SX3")                                                                                                             
	SX3->(DbSetOrder(2)) // Campo                                                                                                   
	For nX := 1 to Len(aCpoGDa)                                                                                                     
		If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
			If ALLTRIM(SX3->X3_CAMPO)=="RGN_DESCR" 
				cTitCpo:=STR0311//Doencas Profissionais            
			ElseIf ALLTRIM(SX3->X3_CAMPO)=="RGN_CODDOE"
				cTitCpo:=STR0248//Cod.Doencas			
			ElseIf ALLTRIM(SX3->X3_CAMPO)=="RGN_QTD1"
				cTitCpo:=STR0312//N∞ de Casos
			Endif								
			Aadd(aHead,{cTitCpo ,;                                                                                         
				SX3->X3_CAMPO	,;                                                                                                       
				SX3->X3_PICTURE,;                                                                                                       
				SX3->X3_TAMANHO,;                                                                                                       
				SX3->X3_DECIMAL,;                                                                                                       
				IIF(ALLTRIM(SX3->X3_CAMPO)=="RGN_DESCR","NaoVazio()",SX3->X3_VALID)	,;                                                                                                       
				SX3->X3_USADO	,;                                                                                                       
				SX3->X3_TIPO	,;                                                                                                       
				SX3->X3_F3 		,;                                                                                                       
				SX3->X3_CONTEXT,;                                                                                                       
				SX3->X3_CBOX	,;                                                                                                       
				SX3->X3_RELACAO})                                                                                                       
		Endif                                                                                                                         
	Next nX
	If Len(aListHS1)==0  
		aAux := {}                                                                                                                      
		For nX := 1 to Len(aCpoGDa)                                                                                                     
			If DbSeek(aCpoGDa[nX])                                                                                                        
				Aadd(aAux,CriaVar(SX3->X3_CAMPO))                                                                                          
			Endif                                                                                                                         
		Next nX                                                                                                                         
		Aadd(aAux,.F.)                                                                                                                  
		Aadd(aListHS1,aAux)                                                                                                                 
    Endif 

	oGetHS:= MsNewGetDados():New(200,010,250,350,GD_INSERT+GD_UPDATE+GD_DELETE,,,,,,12,,,,oPastaHS:aDialogs[1],aHead,aListHS1)                                   

	//========================================================================================================
	//Higiene e seguranca - Parte 2
	//========================================================================================================	
	
	@ 005,005 TO  140,180 LABEL STR0249			                 									    		 								 PIXEL OF oPastaHS:aDialogs[2]//Atividade da Medicina de Trabalho
	@ 020,020 Say  STR0250																											Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//Exames de Admissao
	@ 020,110 MsGet oEditHS24 Var nEditHS24 Valid(nEditHS27:=nEditHS24+nEditHS25+nEditHS26,oEditHS27:Refresh(),nEditHS29:=nEditHS27+nEditHS28,oEditHS29:Refresh()) ;
	Picture "@E 999,999,999.99"	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 030,020 Say  STR0251																											Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//Exames Periodicos
	@ 030,110 MsGet oEditHS25 Var nEditHS25 Valid(nEditHS27:=nEditHS24+nEditHS25+nEditHS26,oEditHS27:Refresh(),nEditHS29:=nEditHS27+nEditHS28,oEditHS29:Refresh()) ;
	Picture "@E 999,999,999.99"																										Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 040,020 Say  STR0252																											Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//Exames ocasionais e Complem.
	@ 040,110 MsGet oEditHS26 Var nEditHS26 Valid(nEditHS27:=nEditHS24+nEditHS25+nEditHS26,oEditHS27:Refresh(),nEditHS29:=nEditHS27+nEditHS28,oEditHS29:Refresh()) ;
	Picture "@E 999,999,999.99"																										Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 050,010 Say Replicate("_",185)				 																				Size 160,008 PIXEL OF oPastaHS:aDialogs[2]
	@ 060,010 Say  STR0253 																											Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//Total de Exames Medico efetuados
	@ 060,110 MsGet oEditHS27 Var nEditHS27 Picture "@E 999,999,999.99"	When .F.													Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 070,010 Say  STR0254																											Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//N∞ de visitas efectuadas aos postos 
	@ 080,010 Say  STR0194		 																									Size 100,008 PIXEL OF oPastaHS:aDialogs[2]//de trabalho
	@ 070,110 MsGet oEditHS28 Var nEditHS28 Valid(nEditHS29:=nEditHS27+nEditHS28,oEditHS29:Refresh())Picture "@E 999,999,999.99"	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 090,010 Say Replicate("_",185)				 																				Size 160,008 PIXEL OF oPastaHS:aDialogs[2]
	@ 100,010 Say STR0255										 																	Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Desp.Medicina de trabalho(em contos)
	@ 100,110 MsGet oEditHS29 Var nEditHS29 Picture "@E 999,999,999.99" When .F.			   										Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	
	
	@ 005,185 TO  050,380 LABEL STR0256											                 												 PIXEL OF oPastaHS:aDialogs[2]//Comissoes de Higiene e Seguranca
	@ 020,195 Say STR0257																											Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Reunioes anuais de Higiene e Seguranca
	@ 020,300 MsGet oEditHS30 Var nEditHS30 Picture "@E 999,999.99"																	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 030,195 Say STR0258																											Size 080,008 PIXEL OF oPastaHS:aDialogs[2]//Visitas aos locais de Trabalho
	@ 030,300 MsGet oEditHS31 Var nEditHS31 Picture "@E 999,999.99"																	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	
	@ 055,185 TO  090,380 LABEL STR0259															  									             PIXEL OF oPastaHS:aDialogs[2]//Acoes de Seguranca e sensibilizacao de acidente de trabalho
	@ 070,195 Say STR0261																											Size 080,008 PIXEL OF oPastaHS:aDialogs[2]//N∞ de Pessoas
	@ 070,300 MsGet oEditHS32 Var nEditHS32 Picture "@E 999,999.99"																	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	
	@ 100,185 TO  140,380 LABEL STR0260														    									             PIXEL OF oPastaHS:aDialogs[2]//Pessoas reclassificadas ou recolocadas em resultado em materia de seguranca
	@ 115,195 Say STR0262																											Size 080,008 PIXEL OF oPastaHS:aDialogs[2]//N∞ de Accoes desenvolvidas
	@ 115,300 MsGet oEditHS33 Var nEditHS33 Picture "@E 999,999.99"																	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 125,195 Say STR0263																											Size 080,008 PIXEL OF oPastaHS:aDialogs[2]//N∞ de Pessoas abrangidas pela acoes
	@ 125,300 MsGet oEditHS34 Var nEditHS34 Picture "@E 999,999.99"																	Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	
	@ 150,005 TO  280,380 LABEL STR0264 											    									    			     PIXEL OF oPastaHS:aDialogs[2]//Custos com a prevencao de acidentes e doencaS profissionais
	@ 165,010 Say STR0265																											Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Encargos da estrutura da medicina de trabalho
	@ 175,010 Say STR0266																	 										Size 060,008 PIXEL OF oPastaHS:aDialogs[2]//e seguranca no trabalho
	@ 165,177 MsGet oEditHS35 Var nEditHS35 Picture "@E 999,999,999.99"															Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 185,010 Say STR0267								 																			Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Custos com equipamento de protecao
	@ 185,177 MsGet oEditHS36 Var nEditHS36 Picture "@E 999,999,999.99"															Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 195,010 Say STR0268 																											Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Custos com formacao e prevencao em risco
	@ 195,177 MsGet oEditHS37 Var nEditHS37 Picture "@E 999,999,999.99"															Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	@ 205,010 Say STR0269																										 	Size 160,008 PIXEL OF oPastaHS:aDialogs[2]//Outros Custo
	@ 205,177 MsGet oEditHS38 Var nEditHS38 Picture "@E 999,999,999.99"															Size 060,009 PIXEL OF oPastaHS:aDialogs[2]
	

	DEFINE SBUTTON FROM 298, 308 TYPE 1 ACTION (nOpc:=1,oDlg6:End()) ENABLE OF oDlg6
	DEFINE SBUTTON FROM 298, 351 TYPE 2 ACTION (oDlg6:End()) ENABLE OF oDlg6
ACTIVATE MSDIALOG oDlg6 CENTERED                                            

//==============================================================================================================================================
//==================================Gravacao dos dados Higiene e Seguranca Social do Balanco Social=============================================                                                                              
//==============================================================================================================================================
If nOpc==1         
	Aadd(aGravHS,{"H"  ,"3.1.2"    ,"0902"     , " "    ," "     ,"1"  ," "    ,nEditHS1 ,0,0,0})//N∞Acidentes com Baixa(1 a 3 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.3"    ,"0902"     , " "    ," "     ,"1"  ," "    ,nEditHS2 ,0,0,0})//N∞de dias perdidos com baixa(1 a 3 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.2"    ,"0907"     , " "    ," "     ,"2"  ," "    ,nEditHS3 ,0,0,0})//N∞Acidentes com Baixa(1 a 3 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.3"    ,"0907"     , " "    ," "     ,"2"  ," "    ,nEditHS4 ,0,0,0})//N∞de dias perdidos com baixa(1 a 3 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.2"    ,"0903"     , " "    ," "     ,"1"  ," "    ,nEditHS5 ,0,0,0})//N∞Acidentes com Baixa(4 a 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.3"    ,"0903"     , " "    ," "     ,"1"  ," "    ,nEditHS6 ,0,0,0})//N∞de dias perdidos com baixa(4 a 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.2"    ,"0908"     , " "    ," "     ,"2"  ," "    ,nEditHS7 ,0,0,0})//N∞Acidentes com Baixa(4 a 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.3"    ,"0908"     , " "    ," "     ,"2"  ," "    ,nEditHS8 ,0,0,0})//N∞de dias perdidos com baixa(4 a 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.4"    ,"0904"     , " "    ," "     ,"1"  ," "    ,nEditHS9 ,0,0,0})//N∞Acidentes com Baixa(mais de 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.1"    ,"0904"     , " "    ," "     ,"1"  ," "    ,nEditHS10,0,0,0})//N∞de dias perdidos com baixa(mais de 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.2"    ,"0909"     , " "    ," "     ,"2"  ," "    ,nEditHS11,0,0,0})//N∞Acidentes com Baixa(mais de 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.3"    ,"0909"     , " "    ," "     ,"2"  ," "    ,nEditHS12,0,0,0})//N∞de dias perdidos com baixa(mais de 30 dias de baixas)
	Aadd(aGravHS,{"H"  ,"3.1.4"    ,"0905"     , " "    ," "     ,"1"  ," "    ,nEditHS13,0,0,0})//N∞Total de acidentes(Mortais)
	Aadd(aGravHS,{"H"  ,"3.1.5"    ,"0910"     , " "    ," "     ,"2"  ," "    ,nEditHS14,0,0,0})//N∞Total de acidentes(Mortais)
	Aadd(aGravHs,{"H"  ,"3.1.4"    ," "        , " "    ," "     ," "  ," "    ,nEditHS21,0,0,0})//N∞ de casos de incapacidade permanente declarados no ano
	Aadd(aGravHS,{"H"  ,"3.1.4.1"  ," "        , " "    ," "     ," "  ," "    ,nEditHS22,0,0,0})//N∞ de casos de incapacidade permanente absoluta
	Aadd(aGravHS,{"H"  ,"3.1.4.2"  ," "        , " "    ," "     ," "  ," "    ,nEditHS23,0,0,0})//N∞ de casos de incapacidade permanente parcial
	nCnt:=0
    nCntReg:=0
    aListHS1:=oGetHS:aCols
    For nCnt:=1 To Len(aListHS1)                            
		If !aListHS1[nCnt][4]    
			nCntReg++
			Aadd(aGravHS,{"H","3.2",StrZero(nCntReg,4),aListHS1[nCnt][1]," "," ",aListHS1[nCnt][2],aListHS1[nCnt][3],0,0,0})
		Endif
	Next      
	If nCntReg<12
	    For nCnt:=1 To 12-nCntReg                            
			Aadd(aGravHS,{"H","3.2",StrZero(nCntReg+nCnt,4), " "    ," "    ," "  ," ",0,0,0,0})
		Next      
	Endif
	Aadd(aGravHS,{"H"  ,"3.3.1.1"  ," "        , " "    ," "    ," "  ," "    ,nEditHS24,0,0,0})//Exames de Admissao
	Aadd(aGravHS,{"H"  ,"3.3.1.2"  ," "        , " "    ," "    ," "  ," "    ,nEditHS25,0,0,0})//Exames Periodicos
	Aadd(aGravHS,{"H"  ,"3.3.1.3"  ," "        , " "    ," "    ," "  ," "    ,nEditHS26,0,0,0})//Exames Ocasionais e Complementares
	Aadd(aGravHS,{"H"  ,"3.3.1"    ," "        , " "    ," "    ," "  ," "    ,nEditHS27,0,0,0})//Total de Exames Efetuados
	Aadd(aGravHS,{"H"  ,"3.3.2"    ," "        , " "    ," "    ," "  ," "    ,nEditHS28,0,0,0})//N∞ de visitas efetuadas aos postos de Trabalho
	Aadd(aGravHs,{"H"  ,"3.3.3"    ," "        , " "    ," "    ," "  ," "    ,nEditHS29,0,0,0})//Desp.Medicina de Trabalho
	Aadd(aGravHS,{"H"  ,"3.4.1"    ," "        , " "    ," "    ," "  ," "    ,nEditHS30,0,0,0})//Reunioes Anuais de Higiene e Seguranca(Comissoes de Higiene e seguranca)
	Aadd(aGravHS,{"H"  ,"3.4.2"    ," "        , " "    ," "    ," "  ," "    ,nEditHS31,0,0,0})//Visitas aos Locais de Trabalho(Comissoes de Higiene e seguranca)
	Aadd(aGravHS,{"H"  ,"3.5.1"    ," "        , " "    ," "    ," "  ," "    ,nEditHS32,0,0,0})//N∞ de Pessoas(Acoes de Segurancae Sensibilizacao de acidente de trabalho)
	Aadd(aGravHs,{"H"  ,"3.6.1"    ," "        , " "    ," "    ," "  ," "    ,nEditHS33,0,0,0})//N∞de acoes desenvolvidas
	Aadd(aGravHs,{"H"  ,"3.6.2"    ," "        , " "    ," "    ," "  ," "    ,nEditHS34,0,0,0})//N∞ de pessoas abrangidas pela acao
	Aadd(aGravHs,{"H"  ,"3.7.1"    ," "        , " "    ," "    ," "  ," "    ,0,0,nEditHS35,0})//Encargos da Estrutura da Medicina de Trabalho e seguranca
	Aadd(aGravHs,{"H"  ,"3.7.2"    ," "        , " "    ," "    ," "  ," "    ,0,0,nEditHS36,0})//Custos com equipamento de protecao
	Aadd(aGravHs,{"H"  ,"3.7.3"    ," "        , " "    ," "    ," "  ," "    ,0,0,nEditHS37,0})//Custos com Formacao e Prevencao
	Aadd(aGravHs,{"H"  ,"3.7.4"    ," "        , " "    ," "    ," "  ," "    ,0,0,nEditHS38,0})//Outros Custos

	MsgRun(STR0137,STR0140, {||GravBS(aGravHS,cFilEmp,cAnoEmp," ")})
Endif

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥BalSocFP() ≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Balanco Social-Formacao Profissional                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function BalSocFP(cFilEmp,cAnoEmp)
Local nOpc:=0
Local cNum:=""     
Local nH0100:=0,nH0249:=0,nH0499:=0,nH0999:=0,nH1000:=0,nVlrFp:=0              
Local nDir  :=0,nQSup :=0,nQMed :=0,nQInt :=0,nPAQ  :=0,nPSQ  :=0,nPNQ  :=0,nPAp :=0, nCount:=0
Local aGravFP:={},aListFP1:={},aListFP2:={},aListFP3:={},aListFP4:={}
Local oListFP1,oListFP2,oListFP3,oListFP4
Private oDlg5     

aListFP1:={}
Aadd(aListFP1,{STR0270	,0,0,0,0,0})//Numero de acoes internas
Aadd(aListFP1,{STR0271	,0,0,0,0,0})//Numero de acoes externas
Aadd(aListFP1,{STR0272	,0,0,0,0,0})//Numero Total das acoes

aListFP2:={}
Aadd(aListFP2,{STR0273	,0,0,0,0,0,0,0,0,0})//Numero de participantes em accoes internas
Aadd(aListFP2,{STR0274	,0,0,0,0,0,0,0,0,0})//Numero de participantes em accoes externas
Aadd(aListFP2,{STR0275	,0,0,0,0,0,0,0,0,0})//Numero Total de participantes
        
aListFP3:={}
Aadd(aListFP3,{STR0276	,0,0,0,0,0,0,0,0,0})//Numero de horas em accoes externas
Aadd(aListFP3,{STR0277	,0,0,0,0,0,0,0,0,0})//Numero de horas em accoes internas
Aadd(aListFP3,{STR0278	,0,0,0,0,0,0,0,0,0})//"Numero Total de horas
        
aListFP4:={}
Aadd(aListFP4,{STR0279	,0})//Custos Totais de Formacao
Aadd(aListFP4,{STR0280	,0})//Custos em acoes internas
Aadd(aListFP4,{STR0281	,0})//Custos em horas em accoes externas

//==============================================================================================================================================
//==================================Processando os dados da Formacao Profissional do Balanco Social=============================================                                                                              
//==============================================================================================================================================
cQryFP:=" SELECT RGN_ITEM,RGN_SUBITE,RGN_QTD1,RGN_VLR1"
cQryFP+=" FROM "+RetSqlName("RGN")+" RGN "
cQryFP+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryFP+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryFP+=" AND RGN_PASTA = 'P' "
cQryFP+=" AND D_E_L_E_T_='' "  
cQryFP+=" ORDER BY RGN_ITEM, RGN_SUBITE "
cQryFP := ChangeQuery(cQryFP)

If Select("TRBFP")>0
	DbSelectArea("TRBFP")
	TRBFP->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryFP),"TRBFP",.F.,.T.)
If TRBFP->(!Eof())
	Do While TRBFP->(!Eof())
		cItem:=Alltrim(TRBFP->RGN_ITEM)
		Do While TRBFP->(!Eof()) .And. cItem==Alltrim(TRBFP->RGN_ITEM)//Numero Total das Acoes
			If Alltrim(TRBFP->RGN_SUBITE)=="0801"//Menos de 100 Horas
				nH0100:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0802"//De 100 a 249 Horas
				nH0249:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0803"//De 250 a 499 Horas 
				nH0499:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0804"//De 500 a 999 Horas
				nH0999:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0805"//Mais de 1000 Horas
				nH1000:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0101"//Dirigente
				nDir  :=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0102"//Quadro Superior
				nQSup:=TRBFP->RGN_QTD1
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0103"//Quadro Medio
				nQMed:=TRBFP->RGN_QTD1 
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0104"//Quadro Intermediario
				nQInt:=TRBFP->RGN_QTD1 				 
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0105"//Profissional Altamente qualificado e qualificado
				nPAQ :=TRBFP->RGN_QTD1 
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0106"//Profissional Semiqualificado
				nPSQ :=TRBFP->RGN_QTD1 
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0107"//Profissional nao qualificado
				nPNQ :=TRBFP->RGN_QTD1 
			ElseIf Alltrim(TRBFP->RGN_SUBITE)=="0108"//Praticante/Aprendiz
				nPAp :=TRBFP->RGN_QTD1
			Endif
			nVlrFP:=TRBFP->RGN_VLR1
			TRBFP->(DbSkip())
		End
		If Alltrim(cItem)=="4.1"//Numero total das acoes     	            
			aListFP1[3][2]:=nH0100
			aListFP1[3][3]:=nH0249
			aListFP1[3][4]:=nH0499
			aListFP1[3][5]:=nH0999
			aListFP1[3][6]:=nH1000
		ElseIf Alltrim(cItem)=="4.1.1"//Numero de acoes internas
			aListFP1[1][2]:=nH0100
			aListFP1[1][3]:=nH0249
			aListFP1[1][4]:=nH0499
			aListFP1[1][5]:=nH0999
			aListFP1[1][6]:=nH1000
		ElseIf Alltrim(cItem)=="4.1.2"//Numero de acoes externas
			aListFP1[2][2]:=nH0100
			aListFP1[2][3]:=nH0249
			aListFP1[2][4]:=nH0499
			aListFP1[2][5]:=nH0999
			aListFP1[2][6]:=nH1000
		ElseIf Alltrim(cItem)=="4.2"//Numero total de participantes    	            
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP2[3][2]:=nDir
			aListFP2[3][3]:=nQSup
			aListFP2[3][4]:=nQMed
			aListFP2[3][5]:=nQInt
			aListFP2[3][6]:=nPAQ
			aListFP2[3][7]:=nPSQ
			aListFP2[3][8]:=nPNQ
			aListFP2[3][9]:=nPAp
			aListFP2[3][10]:=nTot
		ElseIf Alltrim(cItem)=="4.2.1"//Numero de participantes de acoes internas
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP2[1][2]:=nDir
			aListFP2[1][3]:=nQSup
			aListFP2[1][4]:=nQMed
			aListFP2[1][5]:=nQInt
			aListFP2[1][6]:=nPAQ
			aListFP2[1][7]:=nPSQ
			aListFP2[1][8]:=nPNQ
			aListFP2[1][9]:=nPAp
			aListFP2[1][10]:=nTot
		ElseIf Alltrim(cItem)=="4.2.2"//Numero de participantes de acoes externas
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP2[2][2]:=nDir
			aListFP2[2][3]:=nQSup
			aListFP2[2][4]:=nQMed
			aListFP2[2][5]:=nQInt
			aListFP2[2][6]:=nPAQ
			aListFP2[2][7]:=nPSQ
			aListFP2[2][8]:=nPNQ
			aListFP2[2][9]:=nPAp
			aListFP2[2][10]:=nTot
		ElseIf Alltrim(cItem)=="4.3"//Numero Total de Horas	            
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP3[3][2]:=nDir
			aListFP3[3][3]:=nQSup
			aListFP3[3][4]:=nQMed
			aListFP3[3][5]:=nQInt
			aListFP3[3][6]:=nPAQ
			aListFP3[3][7]:=nPSQ
			aListFP3[3][8]:=nPNQ
			aListFP3[3][9]:=nPAp
			aListFP3[3][10]:=nTot
		ElseIf Alltrim(cItem)=="4.3.1"//Numero de Horas de acoes internas
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP3[1][2]:=nDir
			aListFP3[1][3]:=nQSup
			aListFP3[1][4]:=nQMed
			aListFP3[1][5]:=nQInt
			aListFP3[1][6]:=nPAQ
			aListFP3[1][7]:=nPSQ
			aListFP3[1][8]:=nPNQ
			aListFP3[1][9]:=nPAp
			aListFP3[1][10]:=nTot
		ElseIf Alltrim(cItem)=="4.3.2"//Numero de Horas de acoes externas
			nTot:=nDir+nQSup+nQMed+nQInt+nPAQ+nPSQ+nPNQ+nPAp
			aListFP3[2][2]:=nDir
			aListFP3[2][3]:=nQSup
			aListFP3[2][4]:=nQMed
			aListFP3[2][5]:=nQInt
			aListFP3[2][6]:=nPAQ
			aListFP3[2][7]:=nPSQ
			aListFP3[2][8]:=nPNQ
			aListFP3[2][9]:=nPAp
			aListFP3[2][10]:=nTot
		ElseIf Alltrim(cItem)=="4.4.1"//Custos Totais de formacao      
			aListFP4[1][2]:=nVlrFp
		ElseIf Alltrim(cItem)=="4.4.2"//Custos em acoes internas
			aListFP4[2][2]:=nVlrFp
		ElseIf Alltrim(cItem)=="4.4.3"//Custos em acoes externas
			aListFP4[3][2]:=nVlrFp
		Endif
		//Zerando os valores das variaveis
		nH0100:=0
		nH0249:=0
		nH0499:=0
		nH0999:=0
		nH1000:=0              
		nDir  :=0
		nQSup :=0
		nQMed :=0
		nQInt :=0
		nPAQ  :=0
		nPSQ  :=0
		nPNQ  :=0
		nPAp  :=0
	End
Endif	
//==============================================================================================================================================
//==================================Layout dos dados da formacao profissional do Balanco Social==================================================                                                                              
//==============================================================================================================================================

DEFINE MSDIALOG oDlg5 TITLE STR0035 FROM 178,181 TO 800,967 PIXEL//Formacao Profissional


	@ 005,005 TO  070,380 LABEL STR0282 PIXEL OF oDlg5//N∞ de Acoes

	@ 020,010 ListBox oListFp1 Fields ;
	HEADER "",STR0283,STR0284,STR0285,STR0286,STR0287," "; //Menos de 100 horas#De 100 a 249 horas#De 250 a 499 horas#De 500 a 999 Horas#1000 e mais horas
	COLSIZES 100,50,50,50,50,120 SIZE 360,040 Of oDlg5 Pixel;
	On DBLCLICK (EditTel("3",aListFp1,oListFp1,STR0282,aListFp1[oListFp1:nAT,01],.F.),oListFp1:Refresh())//N∞ de Acoes
    oListFp1:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListFp1:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListFp1:SetArray(aListFp1)
	oListFp1:bLine := {|| {;
	aListFp1[oListFp1:nAT,01],;  
	aListFp1[oListFp1:nAT,02],;
	aListFp1[oListFp1:nAT,03],;
	aListFp1[oListFp1:nAT,04],;
	aListFp1[oListFp1:nAT,05]}}

	@ 080,005 TO  155,380 LABEL STR0288 PIXEL OF oDlg5//N∞ de Participantes
	@ 095,010 ListBox oListFp2 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 30,30,30,30,30,30,30,30,30,30,70 SIZE 360,045 Of oDlg5 Pixel;                                     
	On DBLCLICK (EditTel("1",aListFp2,oListFp2,STR0035,STR0288,.F.),oListFp2:Refresh())//Formacao Profissional#Numero de Participantes
    oListFp2:Lhscroll:=.T.//Desabilita o scroll horizontal    
	oListFp2:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListFp2:SetArray(aListFp2)
	oListFp2:bLine := {|| {;
	aListFp2[oListFp2:nAT,01],;
	aListFp2[oListFp2:nAT,02],;
	aListFp2[oListFp2:nAT,03],;
	aListFp2[oListFp2:nAT,04],;
	aListFp2[oListFp2:nAT,05],; 
	aListFp2[oListFp2:nAT,06],;
	aListFp2[oListFp2:nAT,07],;
	aListFp2[oListFp2:nAT,08],;						
	aListFp2[oListFp2:nAT,09],;						
	aListFp2[oListFp2:nAT,10]}}

	@ 160,005 TO  225,380 LABEL STR0289 PIXEL OF oDlg5//Duracao das Acoes
	@ 175,010 ListBox oListFp3 Fields ;
	HEADER "",STR0098,STR0099,STR0100,STR0101,STR0102,;
	STR0103,STR0104,STR0105,STR0048," ";//Q.Sup.#Q.Medios#Q.Inter.#Prof.Alt.Qual.eQual.#Prof.Semi Qual.#Prof.mao Qual.#Prat.\Apren.#Total
	COLSIZES 30,30,30,30,30,30,30,30,30,30,70 SIZE 360,045 Of oDlg5 Pixel;
	On DBLCLICK (EditTel("1",aListFp3,oListFp3,STR0035,STR0288,.F.),oListFp3:Refresh())//Formacao Profissional#Numero de Participantes
    oListFp3:Lhscroll:=.T.//Desabilita o scroll horizontal    
	oListFp3:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListFp3:SetArray(aListFp3)
	oListFp3:bLine := {|| {;
	aListFp3[oListFp3:nAT,01],;
	aListFp3[oListFp3:nAT,02],;                                      
	aListFp3[oListFp3:nAT,03],;
	aListFp3[oListFp3:nAT,04],;
	aListFp3[oListFp3:nAT,05],; 
	aListFp3[oListFp3:nAT,06],;
	aListFp3[oListFp3:nAT,07],;
	aListFp3[oListFp3:nAT,08],;
	aListFp3[oListFp3:nAT,09],;								
	aListFp3[oListFp3:nAT,10]}}

	@ 230,005 TO  296,380 LABEL STR0291 PIXEL OF oDlg5//Custos Totais de Acoes
	@ 240,010 ListBox oListFp4 Fields ;
	HEADER "",STR0292," ";//Valor em Contos
	COLSIZES 200,120,20 SIZE 360,040 Of oDlg5 Pixel;
	On DBLCLICK (Iif(oListFP4:nAt<>1,(EditCell(aListFp4,oListFp4,.F.,.F.,2,.F.),aListFp4[1][oListFp4:ColPos]:=aListFp4[2][oListFp4:ColPos]+aListFp4[3][oListFp4:ColPos]),.T.),oListFp4:Refresh())
    oListFp4:Lhscroll:=.F.//Desabilita o scroll horizontal    
	oListFp4:LVscroll:=.F.//Desabilita o scroll Vertical 
	oListFp4:SetArray(aListFp4)
	oListFp4:bLine := {|| {;
	aListFp4[oListFp4:nAT,01],;
	Transform(aListFp4[oListFp4:nAT,02],"@E 999,999,999.99")}}


	DEFINE SBUTTON FROM 298, 308 TYPE 1 ACTION (nOpc:=1,oDlg5:End()) ENABLE OF oDlg5
	DEFINE SBUTTON FROM 298, 351 TYPE 2 ACTION (oDlg5:End()) ENABLE OF oDlg5
ACTIVATE MSDIALOG oDlg5 CENTERED 	
//==============================================================================================================================================
//==================================Gravacao dos dados Formacao Profissional do Balanco Social==================================================                                                                              
//==============================================================================================================================================
If nOpc==1         
	For nCount:=1 To 3       
		If nCount==3
			cNum:=""
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0801 "    , " "    ," "     ," "  ," "     ,aListFp1[1][2]+aListFp1[2][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0802"     , " "    ," "     ," "  ," "     ,aListFp1[1][3]+aListFp1[2][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0803"     , " "    ," "     ," "  ," "     ,aListFp1[1][4]+aListFp1[2][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0804"     , " "    ," "     ," "  ," "     ,aListFp1[1][5]+aListFp1[2][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0805"     , " "    ," "     ," "  ," "     ,aListFp1[1][6]+aListFp1[2][6] ,0      ,0 ,0})
		Else
			cNum:="."+Alltrim(str(nCount))
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0801 "    , " "    ," "     ," "  ," "     ,aListFp1[nCount][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0802"     , " "    ," "     ," "  ," "     ,aListFp1[nCount][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0803"     , " "    ," "     ," "  ," "     ,aListFp1[nCount][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0804"     , " "    ," "     ," "  ," "     ,aListFp1[nCount][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.1"+cNUM),"0805"     , " "    ," "     ," "  ," "     ,aListFp1[nCount][6] ,0      ,0 ,0})
		Endif
    Next                         
	For nCount:=1 To 3
		If nCount==3
			cNum:=""
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0101"     , " "    ," "     ," "  ," "    ,aListFp2[1][2]+aListFp2[2][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0102"     , " "    ," "     ," "  ," "    ,aListFp2[1][3]+aListFp2[2][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0103"     , " "    ," "     ," "  ," "    ,aListFp2[1][4]+aListFp2[2][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0104"     , " "    ," "     ," "  ," "    ,aListFp2[1][5]+aListFp2[2][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0105"     , " "    ," "     ," "  ," "    ,aListFp2[1][6]+aListFp2[2][6] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0106"     , " "    ," "     ," "  ," "    ,aListFp2[1][7]+aListFp2[2][7] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0107"     , " "    ," "     ," "  ," "    ,aListFp2[1][8]+aListFp2[2][8] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0108"     , " "    ," "     ," "  ," "    ,aListFp2[1][9]+aListFp2[2][9] ,0      ,0 ,0})
		Else
			cNum:="."+Alltrim(str(nCount))
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0101"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0102"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0103"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0104"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0105"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][6] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0106"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][7] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0107"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][8] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.2"+cNUM),"0108"     , " "    ," "     ," "  ," "    ,aListFp2[nCount][9] ,0      ,0 ,0})
		Endif
	Next	
	For nCount:=1 To 3
		If nCount==3
			cNum:=""
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0101"     , " "    ," "     ," "  ," "    ,aListFp3[1][2]+aListFp3[2][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0102"     , " "    ," "     ," "  ," "    ,aListFp3[1][3]+aListFp3[2][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0103"     , " "    ," "     ," "  ," "    ,aListFp3[1][4]+aListFp3[2][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0104"     , " "    ," "     ," "  ," "    ,aListFp3[1][5]+aListFp3[2][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0105"     , " "    ," "     ," "  ," "    ,aListFp3[1][6]+aListFp3[2][6] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0106"     , " "    ," "     ," "  ," "    ,aListFp3[1][7]+aListFp3[2][7] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0107"     , " "    ," "     ," "  ," "    ,aListFp3[1][8]+aListFp3[2][8] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0108"     , " "    ," "     ," "  ," "    ,aListFp3[1][9]+aListFp3[2][9] ,0      ,0 ,0})
		Else
			cNum:="."+Alltrim(str(nCount))
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0101"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][2] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0102"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][3] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0103"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][4] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0104"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][5] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0105"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][6] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0106"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][7] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0107"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][8] ,0      ,0 ,0})
			Aadd(aGravFP,{"P"  ,Alltrim("4.3"+cNUM),"0108"     , " "    ," "     ," "  ," "    ,aListFp3[nCount][9] ,0      ,0 ,0})
		Endif
	Next
	Aadd(aGravFP,{"P"  ,"4.4.1"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,aListFp4[2][2]+aListFp4[3][2],0})//Custos em acoes externas
	Aadd(aGravFP,{"P"  ,"4.4.2"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,aListFp4[2][2] ,0})//Custos Totais em Formacao
	Aadd(aGravFP,{"P"  ,"4.4.3"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,aListFp4[3][2],0})//Custos em acoes internas

	MsgRun(STR0138,STR0140, {||GravBS(aGravFP,cFilEmp,cAnoEmp," ")})
Endif
Return	
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥BalSocPsc()≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Balanco Social-Custo Potecao Social Complementar             ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function BalSocPsc(cFilEmp,cAnoEmp)
Local aGravPSC:= {}
Local cQryPSC :=""
Local nEdPsc1 := 0,nEdPsc2 := 0,nEdPsc3 := 0,nEdPsc4 := 0,nEdPsc5 := 0,nEdPsc6 := 0,nEdPsc7 := 0,nEdPsc8 := 0
Local nEdPsc9 := 0,nEdPsc10:= 0,nEdPsc11:= 0,nEdPsc12:= 0,nEdPsc13:= 0,nEdPsc14:= 0,nEdPsc15:= 0,nEdPsc16:= 0
Local nEdPsc17:= 0,nEdPsc18:= 0,nEdPsc19:= 0,nEdPsc20:= 0,nEdPsc21:= 0,nEdPsc22:= 0,nEdPsc23:= 0,nEdPsc24:= 0
Local nEdPsc25:= 0,nOpc    := 0
Local oEdPsc1,oEdPsc2,oEdPsc3,oEdPsc4,oEdPsc5,oEdPsc6,oEdPsc7,oEdPsc8
Local oEdPsc9,oEdPsc10,oEdPsc11,oEdPsc12,oEdPsc13,oEdPsc14,oEdPsc15,oEdPsc16
Local oEdPsc17,oEdPsc18,oEdPsc19,oEdPsc20,oEdPsc21,oEdPsc22,oEdPsc23,oEdPsc24
Local oEdPsc25
Private oDlg7
//==============================================================================================================================================
//==================================Processando dados Protecao Social Complementar do Balanco Social============================================
//==============================================================================================================================================
cQryPSC:=" SELECT RGN_ITEM,RGN_QTD1,RGN_VLR1 "
cQryPSC+=" FROM "+RetSqlName("RGN")+" RGN "
cQryPSC+=" WHERE RGN_FILIAL = '"+ALLTRIM(cFilEmp)+"' " 
cQryPSC+=" AND RGN_ANOBAS = '"+ALLTRIM(cAnoEmp)+"' " 
cQryPSC+=" AND RGN_PASTA = 'S' "
cQryPSC+=" AND D_E_L_E_T_='' "  
cQryPSC+=" ORDER BY RGN_ITEM "

cQryPSC := ChangeQuery(cQryPSC)

If Select("TRBPSC")>0
	DbSelectArea("TRBPSC")
	TRBPSC->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPSC),"TRBPSC",.F.,.T.)
If TRBPSC->(!Eof())
	Do While TRBPSC->(!Eof())
		If Alltrim(TRBPSC->RGN_ITEM)=="5.1.1"//Complementos de Subsidio por doenca e doenca profissional(Prestacoes)
			nEdPsc1:=TRBPSC->RGN_QTD1
			nEdPsc2:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.1.2"//Complementos de pensoes de velhice, de invalidez e de sobrevivencia(Prestacoes)
			nEdPsc3:=TRBPSC->RGN_QTD1
			nEdPsc4:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.1.3"//Complementos de outras prestacoes de seguranca social(Prestacoes)
			nEdPsc5:=TRBPSC->RGN_QTD1
			nEdPsc6:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.2.1"//Complementos de Subsidio por doenca e doenca profissional(Premios)
			nEdPsc7:=TRBPSC->RGN_QTD1
			nEdPsc8:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.2.2"//Complementos de pensoes de velhice, de invalidez e de sobrevivencia(Premios)	
			nEdPsc9:=TRBPSC->RGN_QTD1
			nEdPsc10:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.2.3"//Complementos de pensoes de velhice, de invalidez e de sobrevivencia(Premios)	
			nEdPsc11:=TRBPSC->RGN_QTD1
			nEdPsc12:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.3.1"//Apoio a Infancia
			nEdPsc13:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.3.2"//Apoio a idosos
			nEdPsc14:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.3.3"//Apoio a tempo livres
			nEdPsc15:=TRBPSC->RGN_VLR1
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.3.4"//Outros apoios
			nEdPsc16:=TRBPSC->RGN_VLR1                          
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.1"//Grupos desportivos/casa de pessoal
			nEdPsc17:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.2"//alimentacao
			nEdPsc18:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.3"//Apoio a estudos
			nEdPsc19:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.4"//Saude
			nEdPsc20:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.5"//Habitacao
			nEdPsc21:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.6"//Transportes
			nEdPsc22:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.7"//Seguros especiais
			nEdPsc23:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.8"//Adiantamento e emprestimos
			nEdPsc24:=TRBPSC->RGN_VLR1    		
		ElseIf Alltrim(TRBPSC->RGN_ITEM)=="5.4.9"//Outros apoios
			nEdPsc25:=TRBPSC->RGN_VLR1    		
        Endif
    	TRBPSC->(DbSkip())
    End
Endif
//==============================================================================================================================================
//==================================Layout dados Protecao Social Complementar do Balanco Social============================================
//==============================================================================================================================================
DEFINE MSDIALOG oDlg7 TITLE STR0036 FROM 178,181 TO 770,967 PIXEL//"Protecao Social Complementar"

@ 005,005 TO  55,380 LABEL STR0293																 PIXEL OF oDlg7//Encargos (Prestacoes) de Proteccao Social Diretamente Suportados pela Empresa
@ 010,240 Say STR0072																Size 060,008 PIXEL OF oDlg7//N∞ Trabalhadores
@ 010,300 Say STR0221			     												Size 060,008 PIXEL OF oDlg7//Valor Contos
@ 020,010 Say STR0295																Size 160,008 PIXEL OF oDlg7//Complementos de Subsidio por doenca e doenca profissional
@ 020,240 MsGet oEdPsc1  Var nEdPsc1  Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 020,300 MsGet oEdPsc2  Var nEdPsc2  Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 030,010 Say STR0296																Size 200,008 PIXEL OF oDlg7//Complementos de pensoes de velhice, de invalidez e de sobrevivencia
@ 030,240 MsGet oEdPsc3  Var nEdPsc3  Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 030,300 MsGet oEdPsc4  Var nEdPsc4  Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 040,010 Say STR0297																Size 160,008 PIXEL OF oDlg7//Complementos de outras prestacoes de seguranca social
@ 040,240 MsGet oEdPsc5  Var nEdPsc5  Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 040,300 MsGet oEdPsc6  Var nEdPsc6  Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7

@ 065,005 TO  115,380  LABEL STR0294															 PIXEL OF oDlg7//Encargos (Premios) por Proteccao Socialnao Administrados pela Empresa
@ 070,240 Say STR0072																Size 060,008 PIXEL OF oDlg7//N∞ Trabalhadores
@ 070,300 Say STR0221				     											Size 060,008 PIXEL OF oDlg7//Valor Contos
@ 080,010 Say STR0295																Size 160,008 PIXEL OF oDlg7//Complementos de Subsidio por doenca e doenca profissional
@ 080,240 MsGet oEdPsc7  Var nEdPsc7  Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 080,300 MsGet oEdPsc8  Var nEdPsc8  Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 090,010 Say STR0296																Size 200,008 PIXEL OF oDlg7//Complementos de pensoes de velhice, de invalidez e de sobrevivencia
@ 090,240 MsGet oEdPsc9  Var nEdPsc9  Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 090,300 MsGet oEdPsc10 Var nEdPsc10 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 100,010 Say STR0297																Size 160,008 PIXEL OF oDlg7//Complementos de outras prestacoes de seguranca social
@ 100,240 MsGet oEdPsc11 Var nEdPsc11 Picture "@E 999,999"							Size 060,009 PIXEL OF oDlg7
@ 100,300 MsGet oEdPsc12 Var nEdPsc12 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7

@ 120,005 TO  175,380  LABEL STR0298															 PIXEL OF oDlg7//Prestacoes de Acoes Social

@ 130,010 Say STR0299																Size 060,009 PIXEL OF oDlg7//Apoio a Infancia
@ 130,300 MsGet oEdPsc13 Var nEdPsc13 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 140,010 Say STR0300		 														Size 060,009 PIXEL OF oDlg7//Apoio a Idosos
@ 140,300 MsGet oEdPsc14 Var nEdPsc14 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 150,010 Say STR0301				 												Size 060,009 PIXEL OF oDlg7//Apoio a tempos livres
@ 150,300 MsGet oEdPsc15 Var nEdPsc15 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 160,010 Say STR0302																Size 060,009 PIXEL OF oDlg7//Outros Apoioa
@ 160,300 MsGet oEdPsc16 Var nEdPsc16 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7


@ 185,005 TO  270,380  LABEL STR0303															 PIXEL OF oDlg7//Outras Modalidades de Apoio Social
@ 190,130 Say STR0221			     												Size 060,008 PIXEL OF oDlg7//Valor Contos
@ 200,010 Say STR0304																Size 200,009 PIXEL OF oDlg7//Grupo desportivo/casa de pessoal
@ 210,010 Say STR0305																Size 200,009 PIXEL OF oDlg7//(designacao equivalente)
@ 200,130 MsGet oEdPsc17 Var nEdPsc17 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 220,010 Say STR0306		 														Size 100,009 PIXEL OF oDlg7//Alimentacao
@ 220,130 MsGet oEdPsc18 Var nEdPsc18 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 230,010 Say STR0307			 													Size 100,009 PIXEL OF oDlg7//Apoio a Estudos
@ 230,130 MsGet oEdPsc19 Var nEdPsc19 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 240,010 Say STR0308																Size 100,009 PIXEL OF oDlg7//Saude
@ 240,130 MsGet oEdPsc20 Var nEdPsc20 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 250,010 Say STR0309																Size 100,009 PIXEL OF oDlg7//Habitacao
@ 250,130 MsGet oEdPsc21 Var nEdPsc21 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7

@ 190,300 Say STR0221			     												Size 060,008 PIXEL OF oDlg7//Valor Contos
@ 200,200 Say STR0310			 													Size 100,009 PIXEL OF oDlg7//Transportes
@ 200,300 MsGet oEdPsc22 Var nEdPsc22 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 210,200 Say STR0213										 						Size 200,009 PIXEL OF oDlg7//Seguros especiais
@ 220,200 Say STR0214 																Size 200,009 PIXEL OF oDlg7//(vida,saude,acidentes,pessoais)
@ 210,300 MsGet oEdPsc23 Var nEdPsc23 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7
@ 230,200 Say STR0174						 										Size 100,009 PIXEL OF oDlg7//Adiantamentos e emprestimos
@ 230,300 MsGet oEdPsc24 Var nEdPsc24 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7//
@ 240,200 Say STR0302		 														Size 100,009 PIXEL OF oDlg7//Outros apoios
@ 240,300 MsGet oEdPsc25 Var nEdPsc25 Picture "@E 999,999,999.99"					Size 060,009 PIXEL OF oDlg7

DEFINE SBUTTON FROM 280, 260 TYPE 1 ACTION (nOpc:=1,oDlg7:End()) ENABLE OF oDlg7
DEFINE SBUTTON FROM 280, 306 TYPE 2 ACTION (oDlg7:End()) ENABLE OF oDlg7

ACTIVATE MSDIALOG oDlg7 CENTERED 

//==============================================================================================================================================
//==================================Gravacao dos dados Protecao Social Complementar do Balanco Social===========================================                                                                              
//==============================================================================================================================================
If nOpc==1         
	Aadd(aGravPsc,{"S"  ,"5.1.1"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc1 ,0      ,nEdPsc2 ,0})//Complementos de Subsidio por doenca e doenca profissional(Prestacoes)
	Aadd(aGravPsc,{"S"  ,"5.1.2"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc3 ,0      ,nEdPsc4 ,0})//Complementos de pensoes de velhice, de invalidez e de sobrevivencia(Prestacoes)
	Aadd(aGravPsc,{"S"  ,"5.1.3"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc5 ,0      ,nEdPsc6 ,0})//Complementos de outras prestacoes de seguranca social(Prestacoes)
	Aadd(aGravPsc,{"S"  ,"5.2.1"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc7 ,0      ,nEdPsc8 ,0})//Complementos de Subsidio por doenca e doenca profissional(Premios)
	Aadd(aGravPsc,{"S"  ,"5.2.2"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc9 ,0      ,nEdPsc10,0})//Complementos de pensoes de velhice, de invalidez e de sobrevivencia(Premios)
	Aadd(aGravPsc,{"S"  ,"5.2.3"    ," "     , " "    ," "     ," "  ," "    ,nEdPsc11,0      ,nEdPsc12,0})//Complementos de outras prestacoes de seguranca social(Premios)
	Aadd(aGravPsc,{"S"  ,"5.3.1"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc13,0})//Apoio a Infancia
	Aadd(aGravPsc,{"S"  ,"5.3.2"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc14,0})//Apoio a Idosos
	Aadd(aGravPsc,{"S"  ,"5.3.3"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc15,0})//Apoio a tempos livres
	Aadd(aGravPsc,{"S"  ,"5.3.4"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc16,0})//Outros apoios
	Aadd(aGravPsc,{"S"  ,"5.4.1"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc17,0})//Grupos desportivos/casa de pessoal
	Aadd(aGravPsc,{"S"  ,"5.4.2"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc18,0})//alimentacao
	Aadd(aGravPsc,{"S"  ,"5.4.3"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc19,0})//Apoio a estudos
	Aadd(aGravPsc,{"S"  ,"5.4.4"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc20,0})//Saude
	Aadd(aGravPsc,{"S"  ,"5.4.5"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc21,0})//Habitacao
	Aadd(aGravPsc,{"S"  ,"5.4.6"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc22,0})//Transportes
	Aadd(aGravPsc,{"S"  ,"5.4.7"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc23,0})//Seguros especiais
	Aadd(aGravPsc,{"S"  ,"5.4.8"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc24 ,0})//Adiantamento e emprestimos
	Aadd(aGravPsc,{"S"  ,"5.4.9"    ," "     , " "    ," "     ," "  ," "    ,0       ,0      ,nEdPsc25 ,0})//Outros apoios
	MsgRun(STR0139,STR0140, {||GravBS(aGravPSC,cFilEmp,cAnoEmp," ")})
Endif
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥EditCell() ≥ Autor ≥Marcos Kato             ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Edita a celulas do ListBox	                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function EditCell(aListDad,oListDad,lVer,lHor,nColHorTot,lAltPCol)
Local nListDad:=1
//Valida se a tentativa de alteracao for primeira coluna ou na totalizacao vertical ou na totalizacao horizontal
//caso uma dessas alternativas for verdadeira nao permite alterar
If (oListDad:ColPos<>1 .Or. lAltPCol).And. Iif(lVer,oListDad:nAt<>Len(aListDad),.T.) .And. Iif(lHor,oListDad:ColPos<>nColHorTot,.T.)
    If oListDad:ColPos==1
		lEditCell(@aListDad,oListDad,"@!",oListDad:ColPos)
    Else
		lEditCell(@aListDad,oListDad,"@E 999999",oListDad:ColPos)
    Endif
	aListDad[oListDad:nAt][oListDad:ColPos] 	:= aListDad[oListDad:nAt][oListDad:ColPos]
	
	If (lVer .And. lHor)
		aListDad[Len(aListDad)][oListDad:ColPos]    := 0
		For nListDad:=1 To (Len(aListDad)-1)
			aListDad[Len(aListDad)][oListDad:ColPos]+=aListDad[nListDad][oListDad:ColPos]
		Next  
        
		
		If nColHorTot>0
			aListDad[oListDad:nAt][nColHorTot] := 0
			aListDad[Len(aListDad)][nColHorTot]:=0
			For nListDad:=2 To (nColHorTot-1)
				aListDad[oListDad:nAt][nColHorTot]+=aListDad[oListDad:nAt][nListDad]
			Next                               
			
			For nListDad:=1 To (Len(aListDad)-1)			
				aListDad[Len(aListDad)][nColHorTot]+=aListDad[nListDad][nColHorTot]
			Next
		Endif
		
			
	ElseIf lVer
		aListDad[Len(aListDad)][oListDad:ColPos]    := 0
		For nListDad:=1 To (Len(aListDad)-1)
			aListDad[Len(aListDad)][oListDad:ColPos]+=aListDad[nListDad][oListDad:ColPos]
		Next  
	ElseIf lHor
		If nColHorTot>0
			aListDad[oListDad:nAt][nColHorTot]:= 0
			For nListDad:=2 To (nColHorTot-1)
				aListDad[oListDad:nAt][nColHorTot]+=aListDad[oListDad:nAt][nListDad]
			Next  
		Endif	
	Endif
	oListDad:SetFocus()
	oListDad:GoDown()
Endif
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo   ≥EditTel() ≥ Autor ≥Marcos Kato              ≥ Data ≥ 22/07/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo≥ Monta a tela para a edicao do ListBox                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso     ≥ Microsiga						                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function EditTel(cTipo,aListDad,oListDad,cDescr1,cDescr2,lUltAlt)
Local oEdTel 
Local oDirigen,oQSuper,cQMedio,oQInter,oProfAlt,oProfSem,oProfNQ,oPraApre                  
Local oHE0100,oHE0249,oHE0499,oHE0999,oHE1000
Local oFont10B := TFont():New("Arial",11,11,,.T.,,,,.F.,.F.)     
Local nDirigen:=0,nQSuper:=0,nQMedio:=0,nQInter:=0,nProfAlt:=0,nProfSem:=0,nProfNQ:=0,nPraApre:=0
Local nHE0100  :=0,nHE0249 :=0,nHE0499 :=0,nHE0999 :=0,nHE1000  :=0

Local nOpc:=0,nLin:=0
Local lOk:=.F.
If cTipo=="1".And.(oListDad:nAt<>len(aListDad).or.lUltAlt)
	nDirigen:=aListDad[oListDad:nAt][2]
	nQSuper :=aListDad[oListDad:nAt][3]
	nQMedio :=aListDad[oListDad:nAt][4]
	nQInter :=aListDad[oListDad:nAt][5]
	nProfAlt:=aListDad[oListDad:nAt][6]
	nProfSem:=aListDad[oListDad:nAt][7]
	nProfNQ :=aListDad[oListDad:nAt][8]
	nPraApre:=aListDad[oListDad:nAt][9]
	Do While !lOk
		DEFINE MSDIALOG oEdTel TITLE cDescr1 FROM 337,394 TO 566,968 PIXEL
		
			@ 005,005 TO 114,283 LABEL "" PIXEL OF oEdTel
			@  010 , 015  Say STR0169+" - "+cDescr2+" ("+Alltrim(aListDad[oListDad:nAt][1])+")" Size  250 , 011  Font oFont10B   PIXEL OF oEdTel
			// Cria Componentes Padroes do Sistema
			@  025 , 015  Say STR0322	 													Size  056 , 008   	PIXEL OF oEdTel
			@  025 , 075  MsGet oDirigen Var nDirigen Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  025 , 150  Say STR0315			       										Size  056 , 008     PIXEL OF oEdTel
			@  025 , 210  MsGet oQSuper Var nQSuper   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 015  Say STR0316      													Size  056 , 008     PIXEL OF oEdTel
			@  040 , 075  MsGet oQMedio Var nQMedio   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 150  Say STR0317   		     										Size  056 , 008     PIXEL OF oEdTel
			@  040 , 210  MsGet oQInter Var nQInter   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  055 , 015  Say STR0318														Size  056 , 008    	PIXEL OF oEdTel
			@  055 , 075  MsGet oProfAlt Var nProfAlt Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  055 , 150  Say STR0319														Size  056 , 008    	PIXEL OF oEdTel
			@  055 , 210  MsGet oProfSem Var nProfSem Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  070 , 015  Say STR0320 														Size  056 , 008    	PIXEL OF oEdTel
			@  070 , 075  MsGet oProfNQ Var nProfNQ	  Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  070 , 150  Say STR0321 														Size  056 , 008    	PIXEL OF oEdTel
			@  070 , 210  MsGet oPraApre Var nPraApre Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			DEFINE SBUTTON FROM 090, 192 TYPE 1 ACTION (lOk:=.T.,nOpc:=1,oEdTel:End())  ENABLE OF oEdTel
			DEFINE SBUTTON FROM 090, 234 TYPE 2 ACTION (lOk:=.T.,oEdTel:End()) ENABLE OF oEdTel
		
		ACTIVATE MSDIALOG oEdTel CENTERED  
	End	
	If nOpc==1
		aListDad[oListDad:nAt][2]:=nDirigen	
		aListDad[oListDad:nAt][3]:=nQSuper	
		aListDad[oListDad:nAt][4]:=nQMedio	
		aListDad[oListDad:nAt][5]:=nQInter	
		aListDad[oListDad:nAt][6]:=nProfAlt									
		aListDad[oListDad:nAt][7]:=nProfsem
		aListDad[oListDad:nAt][8]:=nProfNQ	
		aListDad[oListDad:nAt][9]:=nPraApre
		aListDad[oListDad:nAt][10]:=(aListDad[oListDad:nAt][2]+aListDad[oListDad:nAt][3]+aListDad[oListDad:nAt][4]+aListDad[oListDad:nAt][5]+;
		aListDad[oListDad:nAt][6]+aListDad[oListDad:nAt][7]+aListDad[oListDad:nAt][8]+aListDad[oListDad:nAt][9])//Total da Linha
		//Totalizacao 
		aListDad[len(aListDad)][2]:=0
		aListDad[len(aListDad)][3]:=0
		aListDad[len(aListDad)][4]:=0
		aListDad[len(aListDad)][5]:=0
		aListDad[len(aListDad)][6]:=0
		aListDad[len(aListDad)][7]:=0
		aListDad[len(aListDad)][8]:=0
		aListDad[len(aListDad)][9]:=0 
		aListDad[len(aListDad)][10]:=0 		
		For nLin:=1 To (len(aListDad)-1)
			aListDad[len(aListDad)][2]+=aListDad[nlin][2]
			aListDad[len(aListDad)][3]+=aListDad[nLin][3]
			aListDad[len(aListDad)][4]+=aListDad[nLin][4]
			aListDad[len(aListDad)][5]+=aListDad[nLin][5]
			aListDad[len(aListDad)][6]+=aListDad[nLin][6]
			aListDad[len(aListDad)][7]+=aListDad[nLin][7]
			aListDad[len(aListDad)][8]+=aListDad[nLin][8]
			aListDad[len(aListDad)][9]+=aListDad[nLin][9]
			aListDad[len(aListDad)][10]+=aListDad[nLin][10]
		Next

	Endif
Elseif cTipo=="2" .And. (oListDad:nAt<>len(aListDad).or.lUltAlt)
	nQSuper :=aListDad[oListDad:nAt][2]
	nQMedio :=aListDad[oListDad:nAt][3]
	nQInter :=aListDad[oListDad:nAt][4]
	nProfAlt:=aListDad[oListDad:nAt][5]
	nProfSem:=aListDad[oListDad:nAt][6]
	nProfNQ :=aListDad[oListDad:nAt][7]
	nPraApre:=aListDad[oListDad:nAt][8]
	Do While !lOk
		DEFINE MSDIALOG oEdTel TITLE cDescr1 FROM 337,394 TO 566,968 PIXEL
		
			@ 005,005 TO 114,283 LABEL ""  PIXEL OF oEdTel
			@  010 , 015  Say STR0169+" - "+cDescr2+" ("+Alltrim(aListDad[oListDad:nAt][1])+")" Size  250, 011   Font oFont10B  PIXEL OF oEdTel
			@  025 , 015  Say STR0315       												Size  056 , 008     PIXEL OF oEdTel
			@  025 , 075  MsGet oQSuper Var nQSuper   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  025 , 150  Say STR0316      													Size  056 , 008     PIXEL OF oEdTel
			@  025 , 210  MsGet oQMedio Var nQMedio   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 015  Say STR0317   		     										Size  056 , 008     PIXEL OF oEdTel
			@  040 , 075  MsGet oQInter Var nQInter   Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 150  Say STR0318														Size  056 , 008    	PIXEL OF oEdTel
			@  040 , 210  MsGet oProfAlt Var nProfAlt Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  055 , 015  Say STR0319														Size  056 , 008    	PIXEL OF oEdTel
			@  055 , 075  MsGet oProfSem Var nProfSem Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  055 , 150  Say STR0320		 												Size  056 , 008    	PIXEL OF oEdTel
			@  055 , 210  MsGet oProfNQ Var nProfNQ	  Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			@  070 , 015  Say STR0321 												Size  056 , 008    	PIXEL OF oEdTel
			@  070 , 075  MsGet oPraApre Var nPraApre Picture "@E 99999999"              	Size  060 , 009   	PIXEL OF oEdTel
			DEFINE SBUTTON FROM 090, 192 TYPE 1 ACTION (lOk:=.T.,nOpc:=1,oEdTel:End())  ENABLE OF oEdTel
			DEFINE SBUTTON FROM 090, 234 TYPE 2 ACTION (lOk:=.T.,oEdTel:End()) ENABLE OF oEdTel
		
		ACTIVATE MSDIALOG oEdTel CENTERED  
	End	
	If nOpc==1
		aListDad[oListDad:nAt][2]:=nQSuper	
		aListDad[oListDad:nAt][3]:=nQMedio	
		aListDad[oListDad:nAt][4]:=nQInter	
		aListDad[oListDad:nAt][5]:=nProfAlt									
		aListDad[oListDad:nAt][6]:=nProfsem
		aListDad[oListDad:nAt][7]:=nProfNQ	
		aListDad[oListDad:nAt][8]:=nPraApre
		aListDad[oListDad:nAt][9]:=(aListDad[oListDad:nAt][2]+aListDad[oListDad:nAt][3]+aListDad[oListDad:nAt][4]+aListDad[oListDad:nAt][5]+;
		aListDad[oListDad:nAt][6]+aListDad[oListDad:nAt][7]+aListDad[oListDad:nAt][8])//Total da Linha
		//Totalizacao
		If !lUltAlt		         
			aListDad[len(aListDad)][2]:=0
			aListDad[len(aListDad)][3]:=0
			aListDad[len(aListDad)][4]:=0
			aListDad[len(aListDad)][5]:=0
			aListDad[len(aListDad)][6]:=0
			aListDad[len(aListDad)][7]:=0
			aListDad[len(aListDad)][8]:=0
			aListDad[len(aListDad)][9]:=0
			For nLin:=1 To (len(aListDad)-1)
				aListDad[len(aListDad)][2]+=aListDad[nlin][2]
				aListDad[len(aListDad)][3]+=aListDad[nLin][3]
				aListDad[len(aListDad)][4]+=aListDad[nLin][4]
				aListDad[len(aListDad)][5]+=aListDad[nLin][5]
				aListDad[len(aListDad)][6]+=aListDad[nLin][6]
				aListDad[len(aListDad)][7]+=aListDad[nLin][7]
				aListDad[len(aListDad)][8]+=aListDad[nLin][8]
				aListDad[len(aListDad)][9]+=aListDad[nLin][9]
			Next 
		Endif	 
	Endif        
Elseif cTipo=="3"
	nH0100 :=aListDad[oListDad:nAt][2]
	nH0249 :=aListDad[oListDad:nAt][3]
	nH0499 :=aListDad[oListDad:nAt][4]
	nH0999 :=aListDad[oListDad:nAt][5]
	nH1000 :=aListDad[oListDad:nAt][6]
	Do While !lOk
		DEFINE MSDIALOG oEdTel TITLE cDescr1 FROM 337,394 TO 566,968 PIXEL
		
			@ 005,005 TO 114,283 LABEL ""  PIXEL OF oEdTel
			@  010 , 015  Say STR0169+" - "+cDescr2+" ("+Alltrim(aListDad[oListDad:nAt][1])+")" 	Size  250, 011   Font oFont10B  PIXEL OF oEdTel//Manutencao
			@  025 , 015  Say STR0283				      											Size  056 , 008     			PIXEL OF oEdTel//Menos de 100 Horas 
			@  025 , 075  MsGet oHE0100 Var nHE0100   Picture "@E 99999999"              			Size  060 , 009   	PIXEL OF oEdTel
			@  025 , 150  Say STR0284					      										Size  056 , 008     PIXEL OF oEdTel//De 100 a 249 Horas
			@  025 , 210  MsGet oHE0249 Var nHE0249   Picture "@E 99999999"              			Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 015  Say STR0285   		     												Size  056 , 008     PIXEL OF oEdTel//De 250 a 499 Horas
			@  040 , 075  MsGet oHE0499 Var nHE0499   Picture "@E 99999999"              			Size  060 , 009   	PIXEL OF oEdTel
			@  040 , 150  Say STR0286																Size  056 , 008    	PIXEL OF oEdTel//De 500 a 999 Horas
			@  040 , 210  MsGet oHE0999 Var nHE0999 Picture "@E 99999999"              				Size  060 , 009   	PIXEL OF oEdTel
			@  055 , 015  Say STR0287																Size  056 , 008    	PIXEL OF oEdTel//1000 Horas e mais
			@  055 , 075  MsGet oHE1000 Var nHE1000 Picture "@E 99999999"              				Size  060 , 009   	PIXEL OF oEdTel
			DEFINE SBUTTON FROM 090, 192 TYPE 1 ACTION (lOk:=.T.,nOpc:=1,oEdTel:End())  ENABLE OF oEdTel
			DEFINE SBUTTON FROM 090, 234 TYPE 2 ACTION (lOk:=.T.,oEdTel:End()) ENABLE OF oEdTel
		
		ACTIVATE MSDIALOG oEdTel CENTERED  
	End	
	If nOpc==1
		aListDad[oListDad:nAt][2]:=nHE0100
		aListDad[oListDad:nAt][3]:=nHE0249	
		aListDad[oListDad:nAt][4]:=nHE0499	
		aListDad[oListDad:nAt][5]:=nHE0999									
		aListDad[oListDad:nAt][6]:=nHE1000
		//Totalizacao
		aListDad[len(aListDad)][2]:=0
		aListDad[len(aListDad)][3]:=0
		aListDad[len(aListDad)][4]:=0
		aListDad[len(aListDad)][5]:=0
		aListDad[len(aListDad)][6]:=0
		For nLin:=1 To (len(aListDad)-1)
			aListDad[len(aListDad)][2]+=aListDad[nlin][2]
			aListDad[len(aListDad)][3]+=aListDad[nLin][3]
			aListDad[len(aListDad)][4]+=aListDad[nLin][4]
			aListDad[len(aListDad)][5]+=aListDad[nLin][5]
			aListDad[len(aListDad)][6]+=aListDad[nLin][6]
		Next
	Endif
Endif
Return    


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ GravaRGN ≥ Autor ≥ Marcos Kato		      ≥ Data ≥   25.07.08    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Grava os dados no Balanco Social								     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Portugal                                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data     ≥   BOPS    ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥          ≥           ≥											 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function GravBS(aDadRGN,cFilEmp,cAnoBas,cMail)
Local nRGN:=0

DbselectArea("RGN")
RGN->(DbSetOrder(1))
RGN->(DbGoTop())

For nRGN:=1 To Len(aDadRGN)                         
	If DbSeek(cFilEmp+cAnoBas+Alltrim(aDadRGN[nRGN][1])+aDadRGN[nRGN][2]+Space(8-len(aDadRGN[nRGN][2]))+Alltrim(aDadRGN[nRGN][3]))
		RecLock("RGN",.F.)
		RGN->RGN_DATALT	:=dDATABASE
		RGN->RGN_USRALT :=__cUserID
	Else
		RecLock("RGN",.T.)
		RGN->RGN_FILIAL	:=cParFilial
		RGN->RGN_ANOBAS	:=cParAnoBas
		RGN->RGN_DATGER	:=dDATABASE
		RGN->RGN_USRGER :=__cUserID
	Endif
	//==========================================================================================================
	//Balanco Social  - Emprego,Custo Pessoal,Higiene e Seguranca,Formacao Profissional,Inf.Social Compl.
	//==========================================================================================================
	RGN->RGN_PASTA  :=aDadRGN[nRGN][1]
	RGN->RGN_ITEM   :=adadRGN[nRGN][2]
	RGN->RGN_SUBITE :=adadRGN[nRGN][3]
	RGN->RGN_DESCR  :=adadRGN[nRGN][4]
	RGN->RGN_PNTHRS :=Iif(Valtype(adadRGN[nRGN][5])=="C",Val(adadRGN[nRGN][5]),adadRGN[nRGN][5])
	RGN->RGN_LOCAL  :=adadRGN[nRGN][6]
	RGN->RGN_CODDOE :=adadRGN[nRGN][7]
	RGN->RGN_QTD1 	:=adadRGN[nRGN][8]
	RGN->RGN_QTD2 	:=adadRGN[nRGN][9]
	RGN->RGN_VLR1 	:=Round(adadRGN[nRGN][10],2)    
	RGN->RGN_VLR2 	:=Round(adadRGN[nRGN][11],2) 
	RGN->RGN_EMAIL	:=cMail
	RGN->(MsUnlock())
Next
Return
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ ValFilial≥ Autor ≥ Marcos Kato		      ≥ Data ≥   25.07.08    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Validacao do Pergunte Manutencao do Balanco Social de Portugal    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Portugal                                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data     ≥   BOPS    ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥          ≥           ≥											 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ValFilial(cParFil)
Local lRet := .F.

If SM0->(DbSeek(cEmpAnt+cParFil))
	lRet:= .T. 
Else
 	MsgAlert(STR0313,STR0314)	//Informe uma filial valida#Atencao
Endif
Return lRet                                      
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫FunáÑo    ≥ SumTot∫ Autor ≥ Marcos Kato        ∫ Data ≥  28/08/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫DescriáÑo ≥ Totais 						                                ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPM780 - Portugal                                          ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/


Static Function SumTot(cTipo,aListTot,aListDad1,aListDad2,aListDad3,oListTot)
Local nx:=0                  
If cTipo=="1"
	For nx:=1 to Len(aListTot)
		aListTot[nx][2]:=aListDad1[nx][2]+aListDad2[nx][2]+aListDad3[nx][2]
		aListTot[nx][3]:=aListDad1[nx][3]+aListDad2[nx][3]+aListDad3[nx][3]
		aListTot[nx][4]:=aListDad1[nx][4]+aListDad2[nx][4]+aListDad3[nx][4]
		aListTot[nx][5]:=aListDad1[nx][5]+aListDad2[nx][5]+aListDad3[nx][5]
		aListTot[nx][6]:=aListDad1[nx][6]+aListDad2[nx][6]+aListDad3[nx][6]
		aListTot[nx][7]:=aListDad1[nx][7]+aListDad2[nx][7]+aListDad3[nx][7]
		aListTot[nx][8]:=aListDad1[nx][8]+aListDad2[nx][8]+aListDad3[nx][8]
		aListTot[nx][9]:=aListDad1[nx][9]+aListDad2[nx][9]+aListDad3[nx][9]	
	Next         
Else              
	aListTot[1][2]:=aListDad1[1][2]+aListDad2[1][2]
	aListTot[2][2]:=aListDad1[2][2]+aListDad2[2][2]
	aListTot[3][2]:=aListDad1[3][2]+aListDad2[3][2]
	aListTot[1][3]:=aListDad1[1][3]+aListDad2[1][3]
	aListTot[2][3]:=aListDad1[2][3]+aListDad2[2][3]
	aListTot[3][3]:=aListDad1[3][3]+aListDad2[3][3]
Endif                                                          
oListTot:Refresh()

Return


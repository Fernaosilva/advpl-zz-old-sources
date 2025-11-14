#INCLUDE "MDTR970.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 1 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTR970
Relatório de Treinamentos por necessidade legal

@author Felipe Helio dos Santos
@since 04/04/13
/*/ 
//---------------------------------------------------------------------
Function MDTR970()

Local	aNGBEGINPRM	:= NGBEGINPRM(_nVERSAO)
Local	aPerg		:= {}
Local	aArea		:= GetArea()
Private cPerg		:= PADR("MDTR970",Len(SX1->X1_GRUPO))


If !AliasInDic("TJE")
	If !NGINCOMPDIC("UPDMDT57","TGPPNQ",.T.)
		Return
	EndIf
EndIf 
 
//----------------------------------------------------------------
//  Variaveis utilizadas para parametros!                         
//  mv_par01     De Necessidade                                   
//  mv_par02     Até Necessidade
//  mv_par03     De Treinamento                             
//  mv_par04     Até Treinamento                                                                          
//----------------------------------------------------------------

DbSelectArea("SX1") 
DbSetOrder(1)
If !DbSeek(cPerg) //Caso não exista nenhuma pergunta, cria todas
	aPerg := {}
	aAdd(aPerg, { STR0004 , "C" , 12 , 0 , "MDTR970VSX(MV_PAR01,MV_PAR02,1,'TA0')"  , "TA0"  , "G"}) //"De Necessidade  ?"
	aAdd(aPerg, { STR0005 , "C" , 12 , 0 , "MDTR970VSX(MV_PAR01,MV_PAR02,2,'TA0')"  , "TA0"  , "G"}) //"Até Necessidade ?"
	aAdd(aPerg, { STR0006 , "C" , 04 , 0 , "MDTR970VSX(MV_PAR03,MV_PAR04,1,'RA2')"  , "RA2"  , "G"}) //"De Treinamento  ?"
	aAdd(aPerg, { STR0007 , "C" , 04 , 0 , "MDTR970VSX(MV_PAR03,MV_PAR04,2,'RA2')"  , "RA2"  , "G"}) //"Até Treinamento ?"

	NGCHKSX1(cPerg,aPerg)
	NGHelp( "."+cPerg+"01." , STR0008 , .T. ) //"Indique a partir de qual Necessidade deve considerar a impressão do relatório."
	NGHelp( "."+cPerg+"02." , STR0009 , .T. ) //"Indique até qual Necessidade o relatório deve considerar na impressão."
	NGHelp( "."+cPerg+"03." , STR0010 , .T. ) //"Indique a partir de qual Treinamento deve considerar a impressão do relatório."
	NGHelp( "."+cPerg+"04." , STR0011 , .T. ) //"Indique até qual Treinamento o relatório deve considerar na impressão."

	DbSelectArea( "SX1" )
	If DbSeek(cPerg+"02")
		RecLock("SX1", .F.)
			X1_CNT01 := Replicate('Z',X1_TAMANHO)		
		MsUnLock("SX1")
	EndIf
	If DbSeek(cPerg+"04")
		RecLock("SX1", .F.)
			X1_CNT01 := Replicate('Z',X1_TAMANHO)		
		MsUnLock("SX1")
	EndIf
EndIf

If FindFunction("TRepInUse") .AND. TRepInUse()
	oReport := ReportDef()
	oReport:SetPortrait()
	oReport:PrintDialog()
Else
	MDTR970PAD()
EndIf 

RestArea(aArea) 
NGRETURNPRM(aNGBEGINPRM)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTR970PAD
Chamada do relatório padrao

@author Felipe Helio dos Santos
@since 04/04/13
/*/
//---------------------------------------------------------------------

Static Function MDTR970PAD()

Local   aNGBEGINPRM:= NGBEGINPRM(_nVERSAO)

Local   wnrel		:= "MDTR970"
Local   cString	:= "TA0"
Local   cDesc1	:= STR0003//"Relatório de Treinamentos por Necessidade Legal"
Local   cDesc2	:= ""
Local   cDesc3	:= ""
Private aReturn	:= {STR0001, 1, STR0002, 1, 1, 1, "", 1} //"Zebrado"##"Administração"
Private nLastKey	:= 0
private titulo	:= STR0003 //"Relatório de Treinamentos por Necessidade Legal"
private tamanho	:= "M"
Private nomeprog	:= "MDTR970"
Private cabec1,cabec2,cabec3

pergunte(cPerg,.F.)

wnrel	:= "MDTR970"	
WnRel	:= SetPrint(cString,WnRel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"",,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| MDTRPRINT(@lEnd,wnRel,titulo,tamanho)},titulo)

Return   

//---------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Imprime relatório no modelo TReport

@author Felipe Helio dos Santos
@since 04/04/13
/*/
//---------------------------------------------------------------------
Static Function ReportDef() 

Local oSection1
Local oSection2
Local oReport

oReport := TReport():New("MDTR970",STR0003,cPerg,{|oReport| ReportPrint(oReport)},STR0003) //"Relatório de Treinamentos por Necessidade Legal" 
		                    		
Pergunte(oReport:uParam,.F.) 

oSection1 := TRSection():New (oReport,STR0012,{"TA0"} )							//"Necessidade Legal" 
TRCell()  :New(oSection1, "TA0_CODLEG"				    ,"TA0",STR0012,"@!",21,,) //"Necessidade Legal"
TRCell()  :New(oSection1, "Capital(TA0->TA0_EMENTA)" ,"TA0",STR0013,,    80,,) //"Descrição da Necessidade Legal"

oSection2 := TRSection():New (oReport,STR0014,{"TJE"},,,,,,,,,,5 ) 			//"Treinamentos" 
TRCell()  :New(oSection2, "TJE_CALEND" 														,"TJE",STR0014,"@!",16,,) //"Treinamentos"
TRCell()  :New(oSection2, "Capital(NGSEEK('RA2',TJE->TJE_CALEND,1,'RA2->RA2_DESC'))"	,"TJE",STR0015,,    20,,) //"Nome do Treinamento"

Return oReport

//---------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint 
Imprime relatório personalizado

@author Felipe Helio dos Santos 
@since 04/04/13
/*/
//---------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local nContTJE  := 0

If oReport:Cancel()
	Return .T.
EndIf

oReport:SetMeter(RecCount())	

DbSelectArea("TA0")
DbGoTop()

oSection1:Init()
DbSelectArea("TA0")
DbSetOrder(01)
DbSeek(xFilial("TA0")+MV_PAR01,.T.)
	If EOF()
		MsgInfo(STR0016,STR0017) //"Não existem dados para montar o relatório!"###"ATENÇÃO"
		Return .F.
	EndIf
	While !EOF() .AND. xFilial("TA0") == TA0->TA0_FILIAL .AND. TA0->TA0_CODLEG <= MV_PAR02
	
		// Controle para impressão de necessidade legal
		nContTJE := 0
	
		DbSelectArea( "TJE" )
		DbSetOrder( 01 ) // TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA 
		DbSeek( xFilial( "TJE" ) + TA0->TA0_CODLEG )
		While !EoF() .And. TJE->( TJE_FILIAL + TJE_CODLEG ) == xFilial( "TJE" ) + TA0->TA0_CODLEG
			If TJE->TJE_CALEND >= MV_PAR03 .And. TJE->TJE_CALEND <= MV_PAR04
				nContTJE++
			EndIf
			DbSelectArea( "TJE" )
			DbSkip()
		EndDo
		
		//---------------------------------------------------------------------
		// Omite registro de Necessidade legal caso treinamentos da mesma nao 
		// estejam na faixa estabelecida pelos parametros MV_PAR03 e MV_PAR04
		//---------------------------------------------------------------------
		If nContTJE == 0
			DbSelectArea( "TA0" )
			DbSkip()
			Loop		
		EndIf
		
		oSection1:Init()
		oSection1:PrintLine()
		
		DbSelectArea("TJE")
		DbSetOrder(01) //TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA
		DbSeek(xFilial("TJE")+TA0->TA0_CODLEG)
		While !EoF() .AND. TJE->( TJE_FILIAL + TJE_CODLEG ) == xFilial( "TJE" ) + Padr( TA0->TA0_CODLEG,TAMSX3( "TJE_CODLEG" )[1] )
			
			If TJE->TJE_CALEND < MV_PAR03 .OR. TJE->TJE_CALEND > MV_PAR04
				DbSelectArea( "TJE" )
				DbSkip()
				Loop
			EndIf
			
			oReport:IncMeter()
			oSection2:Init()
			oSection2:PrintLine()
			
			DbSelectArea("TJE")
			DbSkip()
		EndDo
		
		DbSelectArea("TA0")
		DbSkip()
		oSection2:Finish()     
		oSection1:Finish()
	EndDo
Return       

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTRPRINT
Função para imprimir o relatório padrão

@author Felipe Helio dos Santos
@since 04/04/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function MDTRPRINT(lEND,WNREL,Titulo,Tamanho)

Local cRODATXT   := ""
Local nCNTIMPR   := 0
Local nContTJE   := 0

Private li := 80 ,m_pag := 1 

nTIPO  := IIf(aReturn[4]==1,15,18)

CABEC1 := STR0018
CABEC2 := STR0019

/*/
0         1         2         3         4         5         6         7         8         9         0         1         2         3        
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
***********************************************************************************************************************************
Modelo:                            Treinamento por Necessidade Legal                             Data: 99/99/9999
Necessidade    Descrição da Necessidade Legal
         Treinamento   Nome do Treinamento
***********************************************************************************************************************************
XXXXXXXXXXXX	 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
				 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

XXXXXXXXXXXX	 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		  XXXX          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
/*/

NGSOMALI( 58 )

DbSelectArea("TA0")
DbSetOrder(01)
DbSeek(xFilial("TA0")+MV_PAR01,.T.)
SetRegua(LastRec())
 
If EoF()
	MsgInfo(STR0016,STR0017) //"Não existem dados para montar o relatório!"###"ATENÇÃO"
	Return .F.
EndIf
 		
While !EOF() .AND. xFilial("TA0") == TA0->TA0_FILIAL .AND. TA0->TA0_CODLEG <= MV_PAR02
	
	// Controle para impressão de necessidade legal
	nContTJE := 0

	DbSelectArea( "TJE" )
	DbSetOrder( 01 ) // TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA 
	DbSeek( xFilial( "TJE" ) + TA0->TA0_CODLEG )
	While !EoF() .And. TJE->( TJE_FILIAL + TJE_CODLEG ) == xFilial( "TJE" ) + TA0->TA0_CODLEG
		If TJE->TJE_CALEND >= MV_PAR03 .And. TJE->TJE_CALEND <= MV_PAR04
			nContTJE++
		EndIf
		DbSelectArea( "TJE" )
		DbSkip()
	EndDo
	
	//---------------------------------------------------------------------
	// Omite registro de Necessidade legal caso treinamentos da mesma nao 
	// estejam na faixa estabelecida pelos parametros MV_PAR03 e MV_PAR04
	//---------------------------------------------------------------------
	If nContTJE == 0
		DbSelectArea( "TA0" )
		DbSkip()
		Loop		
	EndIf

	@Li,00 Psay TA0->TA0_CODLEG
	@Li,15 Psay Capital(TA0->TA0_EMENTA)

	NGSOMALI( 58 )

	DbSelectArea("TJE")
	DbSetOrder(01) //TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA
	DbSeek(xFilial("TJE")+TA0->TA0_CODLEG)
	
		While !EoF() .AND. xFILIAL("TJE") == TJE->TJE_FILIAL .AND. TJE->TJE_CODLEG == TA0->TA0_CODLEG
	  			
	  		If TJE->TJE_CALEND < MV_PAR03 .OR. TJE->TJE_CALEND > MV_PAR04
	  			DbSelectArea( "TJE" )
				DbSkip()
				Loop
			EndIf
	
  			@ Li,009 Psay TJE->TJE_CALEND
  			@ Li,022 Psay Capital(NGSEEK( "RA2",TJE->TJE_CALEND,1,"RA2->RA2_DESC" ))
  			NGSOMALI( 58 )
	
	   		DbSelectArea("TJE")
	   		DbSkip()
		EndDo

 	IncRegua()
	NGSOMALI(58)

	DbSelectArea("TA0")
	DbSkip()

EndDo

Roda(nCntImpr,cRodaTxt,Tamanho)

//----------------------------------------------------------------
// Devolve a condicao original do arquivo principal             
//----------------------------------------------------------------

RetIndex("TA0")
Set Filter To
Set Device to Screen
If aReturn[5] = 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
EndIf
MS_FLUSH()

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} 
Valida parametros de SX1
@Parametros   - vPar01 : Primeiro parâmetro (De)
		 		- vPar02 : Segundo parâmetro  (Até)
				- nOpc   : Opção (1=De,2=Até)
				- cAlias : Tabela de pesquisa
				
@Author Felipe Helio dos Santos
@Since 04/04/13
@Return Lógico
/*/
//--------------------------------------------------------------------- 
Function MDTR970VSX(vPar01,vPar02,nOpc,cAlias)

If nOpc == 1
	If !Empty(vPar01) .AND. !ExistCpo(cAlias,vPar01)
		Return .F.
	EndIf
	If !Empty(vPar01) .AND. !Empty(vPar02) .AND. vPar01 > vPar02
		ShowHelpDlg(STR0017, {STR0020},1,; //"ATENÇÃO"##"Código 'De' não pode ser maior que o código 'Até'." 
								{STR0021},1)	//"Informe um código De menor que o código Até."
		Return .F.
	EndIF
ElseIf nOpc == 2 
	If Empty(vPar02)
		ShowHelpDlg(STR0017,	{STR0022},1,; //"ATENÇÃO"##"Código Até não pode ser vazio."
								{STR0023},1)  //"Informe um código."
	   Return .F.
	ElseIf vPar02 < vPar01
		ShowHelpDlg(STR0017,	{STR0024},1,; //"ATENÇÃO"##"Código Até não pode ser menor que o código De." 
								{STR0025},1)  //"Informe um código 'At'é maior que o código 'De'."
	   Return .F.
	Endif
	If vPar02 = Replicate('Z',Len(vPar01))
	   Return .T.
	Endif
	If !Empty(vPar02) .AND. !ExistCpo(cAlias,vPar02) 
		Return .F.
	EndIf
EndIf
Return 
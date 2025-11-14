#Include "OFIIA340.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA340 ³ Autor ³  Fabio                ³ Data ³ 08/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Entrada NF de Veiculos GM                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico  (Modelo3)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIIA340

PRIVATE aRotina := { { STR0001 ,"axPesqui", 0 , 1},;   //Pesquisar
                      { STR0002 ,"IA340"   , 0 , 2},;   //Visualizar
                      { STR0003 ,"IA340"   , 0 , 4},;   //Alterar
                      { STR0004 ,"IA340"   , 0 , 5},;   //Excluir
                      { STR0005 ,"Processa( {|| IA340IMP() } )"  , 0 , 3}}    //Importar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0006)   //"Garantia Solicitada VW" //"Importacao do Retorno de Garantia da Fabrica"
Private cMarcar:=GetMark()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Markbrow("VIV","VIV_OK","FS_FILIA340BROW()",,.f.,cMarcar)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IA340     ºAutor  ³Fabio               º Data ³  09/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta tela                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IA340(cAlias,nReg,nOpc)

Local bCampo   := { |nCPO| Field(nCPO) }
Local nCntFor := 0
Local cTitulo , cAliasEnchoice
Private aTELA[0][0],aGETS[0]
Private aCpoEnchoice:={}

aRotina := { { "","",0 , 1},;
              { "","",0 , 2},;   
              { "","",0 , 3},;   
              { "","",0 , 4},;   
              { "","",0 , 5 }}   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory("VIV",.t.)         // .t. para carregar campos virtuais

If nOpc == 2
   nOpcE := 2
   nOpcG := 2
ElseIf nOpc == 3
   nOpc  := 4
   nOpcE := 4
   nOpcG := 4
Else
   nOpc  := 5
   nOpcE := 5
   nOpcG := 5
EndIf   

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VIV")

While !Eof().and.(x3_arquivo=="VIV")
   if X3USO(x3_usado).and.cNivel>=x3_nivel.And.!(x3_campo $[VIV_CODCON/VIV_TIPREG/VIV_DATRET])
      AADD(aCpoEnchoice,x3_campo)
   Endif
   &("M->"+x3_campo):= CriaVar(x3_campo)
   dbSkip()
End

If nOpc # 3
   DbSelectArea("VIV")
   For nCntFor := 1 To FCount()
      M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
   Next
Endif

cTitulo       :=STR0001    //"Entrada NF Peca"
cAliasEnchoice:="VIV"

DEFINE MSDIALOG oDlg1 TITLE cTitulo From 9,0 to 28,80	of oMainWnd
EnChoice(cAliasEnchoice,nReg,nOpcE,,,,aCpoEnchoice,{15,1,141,315},,3,,,,,,.F.)
ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||nOpca:=1,If(!obrigatorio(aGets,aTela),nOpca := 0,If(FS_GRAIA340(nOpc),oDlg1:End(),nOpca := 0) )},{||nOpca := 0,oDlg1:End()})

DbSelectArea("VIV")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRAIA00ºAutor  ³Fabio               º Data ³  08/15/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava Importacao                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_GRAIA340(nOpc)
                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar processamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
               
   && Grava Arquivo Pai
   DbSelectArea("VIV")
   If nOpc == 4

      If !RecLock("VIV",.F.)
         Help("  ",1,"REGNLOCK")
         lRet := .f.
         DisarmTransaction()
         Break               
      EndIf
      
      FG_GRAVAR("VIV")
      MsUnlock()         
                       
   ElseIf nOpc == 5
      
      DbSelectArea("VIV")        
      
      If !RecLock("VIV",.F.,.T.)
      
         Help("  ",1,"REGNLOCK")
         lRet := .f.
         DisarmTransaction()
         Break               
      
      EndIf
   
      DbDelete()
      MsUnLock()
      WRITESX2("VIV")
      
    EndIf  
   
End Transaction
                         
Return( .t. )
                                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IA340IMP  ºAutor  ³Fabio               º Data ³  08/15/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava Importacao                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IA340IMP(cAlias,nReg,nOpc)

Local nBarra  := 0
Local cLocPad := GetNewPAr("MV_LOCVEIN","VN")
Private lMSHelpAuto := .t. , lMSErroAuto := .f. , lMsFinalAuto := .f.

If !MsgYesNo(OemToAnsi(STR0007), OemToAnsi(STR0008))

   Return

EndIf

If !( Upper(VIV->VIV_TIPPLA) $ "CVF" )
	MsgStop(STR0009+ Chr(13)+Chr(10)	+STR0011+VIV->VIV_TIPPLA+ Chr(13)+Chr(10),STR0010)
	Return
EndIf

DbSelectArea("VE4")
DbSetOrder(1)

DbSelectArea("VVC")
DbSetOrder(2)
                     
DbSelectArea("VIV")
DbSeek( xFilial("VIV") )
Count to nBarra For VIV->VIV_FILIAL == xFilial("VIV") .And. IsMark("VIV_OK",ThisMark(),ThisInv())

ProcRegua( nBarra )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar processamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
   
   DbSeek( xFilial("VIV") )

   Do While !Eof() .And. VIV->VIV_FILIAL == xFilial("VIV")

	   If IsMark("VIV_OK",ThisMark(),ThisInv()) .And. !FS_FILIA340BROW()

			VE4->(DbSeek(xFilial("VE4")+VIV->VIV_CODMAR))
	
			xAutoCab := {}
			aAdd(xAutoCab,{"VVF_FILIAL"  ,xFilial("VVF")    ,Nil})
			aAdd(xAutoCab,{"VVF_FORPRO"  ,"0"               ,Nil})
			aAdd(xAutoCab,{"VVF_OPEMOV"  ,"0"               ,Nil})
			aAdd(xAutoCab,{"VVF_DATMOV"  ,dDataBase         ,Nil})
			aAdd(xAutoCab,{"VVF_DATEMI"  ,VIV->VIV_DATNFI   ,Nil})
			aAdd(xAutoCab,{"VVF_CODFOR"  ,VE4->VE4_CODFOR   ,Nil})
			aAdd(xAutoCab,{"VVF_LOJA"    ,VE4->VE4_LOJFOR   ,Nil})
			aAdd(xAutoCab,{"VVF_FORPAG"  ,VIV->VIV_CONPAG   ,Nil})
			aAdd(xAutoCab,{"VVF_NUMNFI"  ,VIV->VIV_NUMNFI   ,Nil})
			aAdd(xAutoCab,{"VVF_SERNFI"  ,VIV->VIV_SERNFI   ,Nil})
			aAdd(xAutoCab,{"VVF_VALMOV"  ,VIV->VIV_VALOR    ,Nil})
			aAdd(xAutoCab,{"VVF_NUMPED"  ,VIV->VIV_CODPED   ,Nil})

			xAutoItens := {}
			aAdd(xAutoItens,{"VVG_FILIAL"  ,xFilial("VVG")    ,Nil})
			aAdd(xAutoItens,{"VVG_CHASSI"  ,VIV->VIV_CHASSI   ,Nil})
			aAdd(xAutoItens,{"VVG_CODTES"  ,VE4->VE4_TESENT   ,Nil})
			aAdd(xAutoItens,{"VVG_ESTVEI"  ,"0"               ,Nil})
			aAdd(xAutoItens,{"VVG_CODORI"  ,"0"               ,Nil})
			aAdd(xAutoItens,{"VVG_LOCPAD"  ,cLocPad           ,Nil})
			aAdd(xAutoItens,{"VVG_SITTRI"  ,"0"               ,Nil})
			aAdd(xAutoItens,{"VVG_VALUNI"  ,VIV->VIV_VALOR    ,Nil})
			aAdd(xAutoItens,{"VVG_VCNVEI"  ,VIV->VIV_VALOR    ,Nil})

			xAutoVeic := {}
			aAdd(xAutoVeic,{"VV1_FILIAL"  ,xFilial("VV1")    ,Nil})
			aAdd(xAutoVeic,{"VV1_CODMAR"  ,VIV->VIV_CODMAR   ,Nil})
			aAdd(xAutoVeic,{"VV1_MODVEI"  ,VIV->VIV_MODVEI   ,Nil})
			aAdd(xAutoVeic,{"VV1_FABMOD"  ,VIV->VIV_FABMOD   ,Nil})
			aAdd(xAutoVeic,{"VV1_CHASSI"  ,VIV->VIV_CHASSI   ,Nil})
			aAdd(xAutoVeic,{"VV1_ESTVEI"  ,"0"               ,Nil})
            
         if VVC->(dbSeek(xFilial("VVC")+VIV->VIV_CODMAR+AllTrim(VIV->VIV_COREXT)))
				aAdd(xAutoVeic,{"VV1_CORVEI"  ,VVC->VVC_CODCOR      ,Nil})
			Endif	

			VEIVM000(xAutoCab,xAutoItens,xAutoVeic,3)      
      
			&& Deleta o registro apos importacao
	      DbSelectArea("VIV")        
	      If !RecLock("VIV",.F.,.T.)
	         Help("  ",1,"REGNLOCK")
	         DisarmTransaction()
	         Break               
	      EndIf
	      DbDelete()
	      MsUnLock()
	      WRITESX2("VIV")

		EndIf
		                 
      DbSelectArea("VIV")
      DbSkip()

   EndDo
    
End Transaction
                         
If lMsErroAuto
   
   MostraErro()

EndIf

DbSelectArea("VIV")

Return( !lMsErroAuto )


Function FS_FILIA340BROW()

DbSelectArea("SF1")            
DbSetOrder(1)
If DbSeek(xFilial('SF1')+VIV->VIV_NUMNFI+VIV->VIV_SERNFI)
	DbSelectArea("VIV")
	Return(.t.)
EndIf
	
DbSelectArea("VIV")

Return(.f.)

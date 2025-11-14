#INCLUDE "HSPAHM35.ch"
#INCLUDE "PROTHEUS.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM35  º Autor ³ MARCELO JOSE       º Data ³  11/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ MOVIMENTACAO DO CENTRO CIRURGICO                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³(09/02/06 - Cibele Peria)                                   º±±
±±º          ³Alteracao tratamento dos tipos de leito nas movimentacoes:  º±±
±±º          ³ *Admissao: o leito de origem nao pode ser dos tipos c.ci - º±±
±±º          ³            rurgico, nem pre, nem pos-operatorio.           º±±
±±º          ³            o leito de destino tem que ser do tipo pre-ope- º±±
±±º          ³            ratorio ou c.cirurgico                          º±±
±±º          ³ *Saida   : o leito de origem deve ser do tipo pos-operato- º±±
±±º          ³            rio ou c.cirurgico                              º±±
±±º          ³ *Trasnf  : somente entre de leitos pre, pos ou c.cirurgico.º±±
±±º          ³            para estes mesmos, mais UTI.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³(24/07/06 - Antonio Carlos)                                 º±±
±±º          ³Criar uma legenda c/cor diferenciada p/pacientes que encon- º±±
±±º          ³tram-se no Centro Cirurgico e tem leito de origem  do  tipo º±±
±±º          ³Espera                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM35()
 Local aCorM35 := {{"GAV->GAV_TIPO == '3'",'BR_VERDE'   }, ;
                   {"GAV->GAV_TIPO == '2' .Or. GAV->GAV_TIPO == '5' .Or. GAV->GAV_TIPO == '6'",'BR_AMARELO' }, ;
                   {"GAV->GAV_TIPO == '1'",'BR_AZUL'    }, ;
                   {"GAV->GAV_TIPO == '4'",'BR_VERMELHO'}, ;
                   {"GAV->GAV_TIPO == '7'",'BR_BRANCO'  }, ;
                   {"GAV->GAV_TIPO == '0'",'BR_CINZA'   }}
                         
 Private cSetPerg   := ""
 Private cFilM35    := ""
 Private lFilGm1    := .T. /* SELECIONA FUNCIONARIO QUE PODE ENTRAR NO SETOR */
 Private cGcsTipLoc := "4" /* SELECIONA TIPO DE LEITO                         */
 Private cGcsCodLoc := ""  /* SELECIONA SETOR DE ENFERMAGEM E CIRURGICO       */
 PRIVATE cGcyAtendi := "0"
 Private cGAVTipo			:= ""  // Var usada na funcao de filtro
 Private cCirCodLoc	:= ""  // Var usada na funcao de filtro
 Private cPerg2     := "HSPM35"
 Private cPerg3     := "HSP35B"
 Private cCadastro  := STR0001   //==> esta variavel (cCadastro) tb esta sendo usado no X1_Valid da pergunta 01 (Setor) do grupo HSP35B //"MOVIMENTACAO DO CENTRO CIRURGICO"
 Private aRotina    := {{STR0002, "axPesqui" , 0, 1}, ; //"Pesquisar"
                        {STR0003, "HS_M35ADM", 0, 4}, ; //"Admissao"
                        {STR0004, "HS_M35SAI", 0, 4}, ; //"Saida"
                        {STR0005, "HS_M35TRA", 0, 4}, ; //"Transferencia"
                        {STR0006, "HS_M35REN", 0, 2}, ; //"Reg.Entrada"
                        {STR0007, "HS_M35DES", 0, 4}, ;  //"Despesas"
                        {STR0008	, "HS_RELM35", 0, 2}, ; //"Docs/Relat."
                        {STR0009, "HS_M35LEG", 0, 1}} //"Legenda"
 
 If FS_FilM35("HSP35A", .F.)
  SetKey(VK_F12, {|| FS_FilM35("HSP35A", .T.) })             
  mBrowse(06, 01, 22, 75, "GAV",,,,,, aCorM35,,,,,,,, cFilM35)
 Endif
 
 SetKey(VK_F12)
Return(NIL)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      ADMISSAO                                                           ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION HS_M35ADM(cAlias, nReg, nOpc)
 Local aArea      := GetArea()
 Local cOldQuarto := ""
 Local cOldSetor  := ""
 Local cOldLeito  := ""
 Local cOldRegate := ""
 Local nRecNo_Des := 0

 IF GAV->GAV_TIPO $ "2/5/6"
  HS_MsgInf(STR0010 + ; //"Admissao nao permitida para leitos "
             IIF(GAV->GAV_TIPO == "2", STR0011, ; //"do centro cirurgico"
             IIF(GAV->GAV_TIPO == "5", STR0012, STR0013)), STR0014, STR0015) //"pre-operatorio"###"pos-operatorio"###"Atencao"###"Admissao Centro Cirurgico"
  Return(Nil)
 EndIf

	cGcsTipLoc := "4"   //SO ADMITE PARA O CENTRO CIRURGICO
 cGcsCodLoc := cSetPerg
	cGAVTipo			:= "2/5" // Leitos Destino apenas C. Cirurgico ou Pre-operatorio

 cOldQuarto := GAV->GAV_QUARTO
 cOldSetor  := GAV->GAV_CODLOC
 cOldLeito  := GAV->GAV_LEITO
 cOldregate := GAV->GAV_REGATE
 
 If !Pergunte(cPerg2, .T.)
 	RestArea(aArea) 
  Return(Nil)
 EndIf
                                               
 IF !ApMsgYesNo(STR0016) //"Confirma a Admissao no Leito?"
 	RestArea(aArea)
  Return()
 Endif 
   
 DbSelectArea("GAV")
 DbSetOrder(1)
 If !DbSeek(xFilial("GAV") + cSetPerg + MV_PAR01 + MV_PAR02)
  HS_MsgInf(STR0017 + cSetPerg, STR0014, STR0015) //"Leito nao encontrado no setor "###"Atencao"###"Admissao Centro Cirurgico"
 	RestArea(aArea)  
  Return()
 Endif 
 nRecNo_Des := RecNo()

 If !(GAV->GAV_TIPO $ "2/5") //2=Cirurgico  5=Pre-operatorio
		HS_MsgInf(STR0018, STR0014, STR0015) //"Leito de destino nao e do tipo cirurgico ou pre-operatorio"###"Atencao"###"Admissao Centro Cirurgico"
 	RestArea(aArea)		
  Return(Nil)
 Endif

 IF GAV->GAV_STATUS != "0" 
 	HS_MsgInf(STR0019, STR0014, STR0015) //"O leito informado nao esta vago"###"Atencao"###"Admissao Centro Cirurgico"
 	RestArea(aArea) 	
  Return(Nil)
 EndIf 
  
 Begin Transaction
  //Atualiza o leito de origem para Reservado
  DbSelectArea("GAV")
  DbSetOrder(1)
  If DbSeek(xFilial("GAV") + cOldSetor + cOldQuarto + cOldLeito )
  	RecLock("GAV", .F.)
   	GAV->GAV_RESERV := "Y"
   	GAV->GAV_OBSERV := STR0020 //"LEITO OCUPADO"
   	GAV->GAV_STATUS := "5"
  	MsUnlock()
  EndIf
   
  HS_GrvMovH(cOldRegAte, cSetPerg, MV_PAR01, MV_PAR02, "0", dDataBase, Time() ) /*INTERNACAO NO NOVO LEITO*/
 
  GAV->(DbGoTo(nRecNo_Des))
End Transaction  

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      TRANSFERENCIA                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION HS_M35TRA(cAlias, nReg, nOpc)
 Local nRecNo_Des := 0
 Local aArea      := GetArea()
 Local cOldQuarto := ""
 Local cOldSetor  := ""
 Local coldTipLoc := ""
 Local cOldLeito  := ""
 Local cOldTipo   := ""
 Local cOldRegate := ""
 Local cOriQuarto := ""
 Local cOriSetor  := ""
 Local cOriLeito  := ""
 Local cNewTipLoc := ""

 cGAVTipo			:= "1/2/4/5/6"  //1=Posto 2=C.Cirurgico  4=U.T.I   5=Pre-Operatorio  6=Pos-Operatorio
 
 IF GAV->GAV_CODLOC != cSetPerg
 	HS_MsgInf(STR0021, STR0014, STR0022) //"So admite Transferencia de pacientes Admitidos no Bloco...Operacao cancelada."###"Atencao"###"Transferencia Centro Cirurgico"
 	Return(Nil)
 EndIf

 If !(GAV->GAV_TIPO $ cGAVTipo)
  HS_MsgInf(STR0023, STR0014, STR0022) //"Transferencia permitida somente para leitos do tipo: C.Cirurgico, U.T.I., Pre-operatorio e pos-operatorio"
  Return(Nil)                                        
 Endif 

 cGcsTipLoc	:= "3/4" // Enfermagem ou C.Cirurgico
 cCirCodLoc	:= cSetPerg

 cOldQuarto := GAV->GAV_QUARTO
 cOldSetor  := GAV->GAV_CODLOC
 cOldLeito  := GAV->GAV_LEITO
 cOldTipo   := GAV->GAV_TIPO
 cOldRegAte := GAV->GAV_REGATE
 DbSelectArea("GCS")
 DbSetOrder(1)//1/CODLOC
 DbSeek(xFilial("GCS") + MV_PAR01) 
 cOldTipLoc := GCS->GCS_TIPLOC
 
 DbSelectArea("GAV")
 DbSetOrder(2)
 If DbSeek(xFilial("GAV") + cOldRegAte + "Y" ) /* Pesquisa o leito original reservado*/
  cOriSetor  := GAV->GAV_CODLOC
  cOriQuarto := GAV->GAV_QUARTO
  cOriLeito  := GAV->GAV_LEITO
 Endif 

 If !Pergunte(cPerg3, .T.)
 	RestArea(aArea)   
 	Return(Nil)
 EndIf

 DbSelectArea("GCS")
 DbSetOrder(1)//1/CODLOC
 DbSeek(xFilial("GCS") + MV_PAR01) 
 cNewTipLoc := GCS->GCS_TIPLOC
 
 DbSelectArea("GAV")
 DbSetOrder(1)
 If !DbSeek(xFilial("GAV") + MV_PAR01 + MV_PAR02 + MV_PAR03 )
  HS_MsgInf(STR0017 + MV_PAR01, STR0014, STR0022)  //"Leito nao encontrado no setor "###"Atencao"###"Transferencia Centro Cirurgico"]
 	RestArea(aArea)  
 	Return(Nil)
 Endif	
 
 IF GAV->GAV_STATUS != "0" 
  If !Empty(cOriSetor) .And. cOriSetor == MV_Par01 .And. cOriQuarto == MV_Par02 .And. cOriLeito == MV_PAR03
    HS_MsgInf(STR0043, STR0014, STR0022)  //"O leito selecionado refere-se ao leito de origem do paciente. Utilize a funcao 'Saida'"
  	RestArea(aArea)  
  	Return(Nil)
  Else	
  	HS_MsgInf(STR0019, STR0014, STR0022) //"O leito informado nao esta vago"###"Atencao"###"Transferencia Centro Cirurgico"
  	RestArea(aArea)
   Return(Nil)
  Endif 
 EndIf 

 If GAV->GAV_TIPO $ "2/5/6" .And. cOldTipo $ "2/5/6" .And. GAV->GAV_CODLOC <> cOldSetor
		HS_MsgInf(STR0045, STR0014, STR0022) //"Transferencia entre leitos do tipo Pré operatório, Cirurgico ou Pós operatório só é permitida dentro do mesmo setor"###"Atencao"###"Transferencia Centro Cirurgico" 
 	RestArea(aArea)		
  Return(Nil)
 Endif
 
 If cOldTipLoc == cNewTipLoc .And. cOldTipo == "5" .And. GAV->GAV_TIPO <> "2" 
		HS_MsgInf(STR0046, STR0014, STR0022) //"Transferencia dentro de setores Cirurgicos de um leito do tipo Pré operatório só é permitida para um leito do tipo Cirúrgico"###"Atencao"###"Transferencia Centro Cirurgico" 
 	RestArea(aArea)		
  Return(Nil)
 Endif
 
 If GAV->GAV_CODLOC == cOldSetor .And. cOldTipo == "2" .And. !GAV->GAV_TIPO $ "2/6" 
  HS_MsgInf(STR0047, STR0014, STR0022) //"Transferencia no mesmo setor Cirúrgico de um leito do tipo Cirúrgico só é permitida para um leito do tipo Cirúrgico ou Pós operatório"###"Atencao"###"Transferencia Centro Cirurgico" 
 	RestArea(aArea)		
  Return(Nil)
 Endif

 lFilGm1    := .T.

 If !ApMsgYesNo(STR0025) //"Confirma a Transferencia de Leito ?"
 	RestArea(aArea) 
  Return()
 Endif 

 nRecNo_Des := RecNo()                 

 HS_LibLCC(cOldSetor, cOldQuarto, cOldLeito, cOldRegAte)

 If cNewTipLoc <> "4" //so libera o leito original se a movimentacao nao for dentro do CCirurgico
  DbSelectArea("GAV")
  DbSetOrder(2)
  If DbSeek(xFilial("GAV") + cOldRegAte + "Y" ) /* Pesquisa o leito original reservado*/
   HS_LibLCC(GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, cOldRegAte)
  Endif
 EndIf 
 	
	HS_GrvMovH(cOldRegAte, MV_PAR01, MV_PAR02, MV_PAR03, "0", dDataBase, Time() ) /*INTERNACAO NO NOVO LEITO*/
	
 GAV->(DbGoTo(nRecNo_Des))
Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      MOVIMENTACAO DE SAIDA                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function HS_M35SAI(cAlias, nReg, nOpc)
 Local cOriQuarto := ""
 Local cOriSetor  := ""
 Local cOriLeito  := ""
 Local lRet       := .T.
 Local nRecNo_Des := 0

 Private cCC_Quarto := ""
 Private cCC_Setor  := ""
 Private cCC_Leito  := ""
 Private cCC_RegAte := ""
 Private  __cFExAlta := "HS_LibLCC(cCC_Setor, cCC_Quarto, cCC_Leito, cCC_RegAte)" //Utilizada na funcao HS_M30Alt()
 
 If GAV->GAV_CODLOC != cSetPerg 
  HS_MsgInf(STR0026, STR0014, STR0027) //"So admite Saida do Setor da Entrada do Modulo ...Operacao cancelada."###"Atencao"###"Saida Centro Cirurgico"
  Return(Nil)
 EndIf   

 If !(GAV->GAV_TIPO $ "2/5/6")
  Hs_MsgInf(STR0028, STR0014, STR0027) //"Saida nao permitida para leitos diferentes de Pre-opera´torio, c.cirurgico e pos-operatorio"###"Atencao"###"Saida Centro Cirurgico"
  Return(Ni)
 Endif 
 
 IF !ApMsgYesNo(STR0029 + Alltrim(GAV->GAV_NOME)) //"Confirma a Saida do Paciente? "
  Return()
 Endif
  
 cCC_RegAte := GAV->GAV_REGATE  //RegAte, Setor, Quarto e Leito que esta no CCirurgico
 cCC_Setor  := GAV->GAV_CODLOC 
 cCC_Quarto := GAV->GAV_QUARTO
 cCC_Leito  := GAV->GAV_LEITO
 
 DbSelectArea("GAV")
 DbSetOrder(2)
 If (lOri := DbSeek(xFilial("GAV") + cCC_RegAte + "Y" )) /* Pesquisa o leito original reservado*/
  Begin Transaction

   cOriQuarto := GAV->GAV_QUARTO
   cOriSetor  := GAV->GAV_CODLOC
   cOriLeito  := GAV->GAV_LEITO
   RecLock("GAV", .F.) /* DESMARCA A RESERVA DO LEITO ORIGINAL PARA O RETORNO DO PACIENTE*/
    GAV->GAV_RESERV  := " "
    GAV->GAV_STATUS  := "1"
    GAV->GAV_OBSERV  := Space(Len(GAV->GAV_OBSERV))
   MsUnlock()              
   
   nRecNo_Des := RecNo()
   
   HS_LibLCC(cCC_Setor, cCC_Quarto, cCC_Leito, cCC_RegAte)
 
   GAV->(DbSeek(xFilial("GAV") + cOriSetor + cOriQuarto + cOriLeito ))
   
   GAV->(DbGoTo(nRecNo_Des))
   HS_GrvMovH(GAV->GAV_REGATE, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "0", dDataBase, Time() ) /*INTERNACAO NO NOVO LEITO*/   

  End Transaction 
  GAV->(DbGoTo(nRecNo_Des))
 Else
  lRet := HS_M30ALT("GAV", 0, 2,, .T., cCC_RegAte, .F.)  

  GAV->(DbGoTop())
 Endif
                  
 //FS_RefrBrw()  
Return(Nil)

/******************************************************************************************************************/
Function HS_M35REn(cAlias, nReg, nOpc)
 Local nOpcA   := 0 , nGDOpc  := GD_INSERT + GD_UPDATE + GD_DELETE
 Local aCpoEnc := {	"GAV_REGATE","GAV_NOME","GAV_QUARTO","GAV_LEITO"}
 Local aCGDZ	:= {}, aHGDZ := {}, nUGDZ := 0, oDlgREn, oGav , cOldArq := ""
 
 Private nGdzCodcrm := 0, nGdzNommed := 0, nGdzCodato := 0, nGdzDesato := 0, oGDZ
 
 RegToMemory("GAV", .F.)
 
 HS_BDados("GDZ", @aHGDZ, @aCGDZ, @nUGDZ, 1, M->GAV_REGATE, "'" + M->GAV_REGATE + "' == GDZ->GDZ_REGATE")
 
 nGdzCodcrm := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_CODCRM"})
 nGdzNommed := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_NOMMED"})
 nGdzCodato := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_CODATO"})
 nGdzDesato := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_DESATO"})

 If Len(aCGDZ) <= 1
  DbSelectArea("GMJ")
  DbSetOrder(5)
  If DbSeek(xFilial("GMJ") + GAV->GAV_REGGER )
   DO WHILE !Eof() .AND. GMJ->GMJ_FILIAL == xFilial("GMJ") .AND. GMJ->GMJ_REGGER == GAV->GAV_REGGER
    //If GMJ->GMJ_STATUS == "0"
     cOldArq := Alias()
     DbSelectArea("GE9")
     DbSetOrder(1)
     If DbSeek(xFilial("GE9") + GMJ->GMJ_CODAGE )
      DO WHILE !Eof() .AND. GE9->GE9_FILIAL == xFilial("GE9") .AND. GE9->GE9_CODAGE == GMJ->GMJ_CODAGE
       AADD(aCGDZ,{GE9->GE9_CODCRM,;
                   Posicione("SRA",11,xFilial("SRA")+GE9->GE9_CODCRM,"RA_NOME"),;
                   GE9->GE9_TIPATM,;
                   Posicione("GMC",1,xFilial("GMC")+GE9->GE9_TIPATM,"GMC_DESATO"),;
                   Date(),;
                   TIME(),; 
                   Date(),;
                   "",;
                   .f. } )
       DbSkip()
      EndDo
     EndIf
     DbSelectArea(cOldArq)
    //EndIf
    DbSkip()
   EndDo
  EndIf
 EndIf
 
 DbSelectArea("GAV")
 DEFINE MSDIALOG oDlgREn TITLE cCadastro From 000, 000 To 340, 640	PIXEL of oMainWnd

  oGav := MsMGet():New("GAV", nReg, nOpc,,,, aCpoEnc, {015, 001, 080, 320},, 2,,,, oDlgREn,, .F.,,,.T.)
  oGav:oBox:Align := CONTROL_ALIGN_TOP
  
  oGDZ := MsNewGetDados():New(085, 000, 180, 320, nGDOpc,,,,,,,,,, oDlgREn, aHGDZ, aCGDZ)
  oGdz:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT  

 ACTIVATE MSDIALOG oDlgREn CENTERED ON INIT EnchoiceBar(oDlgREn, {|| nOpcA := 1, IIf(oGDZ:TudoOk(), oDlgREn:End(), nOpcA := 0)}, ;
                                                                 {|| nOpcA := 0, oDlgREn:End()})

 If nOpcA == 1
  Begin Transaction 
   FS_GrvREn(nUGdz)
  End Transaction
 EndIf

Return(Nil)

/*****************************************************************************************************************/
Static Function FS_GrvREn(nUGdz)
 Local nItem := 0, cAliasOld := Alias(), lAchou := .F.
 
 For nItem := 1 To Len(oGdz:aCols)
  DbSelectArea("GDZ")
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GDZ") + M->GAV_REGATE + oGDZ:aCols[nItem, nGdzCodCrm] + oGDZ:aCols[nItem, nGdzCodato])
  If oGdz:aCols[nItem, nUGdz + 1] /* exclusao */
   If lAchou
    RecLock("GDZ", .F., .T.)
     DbDelete()
    MsUnlock()
    WriteSx2("GDZ")
   EndIf 
  Else                             
   RecLock("GDZ", !lAchou)
    HS_GRVCPO("GDZ", oGdz:aCols, oGdz:aHeader, nItem)
    GDZ->GDZ_FILIAL := xFilial("GDZ")
    GDZ->GDZ_REGATE := M->GAV_REGATE
    GDZ->GDZ_LOGARQ := HS_LogArq()
   MsUnlock()                  
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return(Nil)
/******************************************************************************************************************/


Function HS_VldM35()
 Local lRet := .T., nPAScan := 0
 
 If ReadVar() == "M->GDZ_CODCRM"
  If !(lRet := !((nPAScan := aScan(oGdz:aCols, {| aVet | aVet[nGdzCodCrm] == M->GDZ_CODCRM})) > 0 .And. nPAScan <> oGdz:nAt))
   HS_MsgInf(STR0030 + Chr(13) + Chr(10) + STR0031, STR0014,STR0001) //##O profissional ja foi informado no registro"###"de entrada","Atencao" //"MOVIMENTACAO DO CENTRO CIRURGICO"
  ElseIf !(lRet := HS_SeekRet("SRA", "M->GDZ_CODCRM", 11, .F., "GDZ_NOMMED", "RA_NOME"))
   HS_MsgInf(STR0032, STR0014,STR0001) //###Profissional não encontrado","Atencao"
  EndIf
 ElseIf ReadVar() == "M->GDZ_CODATO"
  If !(lRet := !((nPAScan := aScan(oGdz:aCols, {| aVet | aVet[nGdzCodAto] == M->GDZ_CODATO})) > 0 .And. nPAScan <> oGdz:nAt))
   HS_MsgInf(STR0033 + Chr(13) + Chr(10) + STR0034, STR0014,STR0001)  //"Atencao"###O ato medico ja foi informado para outro"###"profissional no registro de entrada","Atencao"
  ElseIf !(lRet := HS_SeekRet("GMC", "M->GDZ_CODATO", 1, .F., "GDZ_DESATO", "GMC_DESATO"))
   HS_MsgInf(STR0035, STR0014,STR0001) //"Atencao"###"Ato medico não encontrado","Atencao" //"MOVIMENTACAO DO CENTRO CIRURGICO"
  EndIf
 EndIf
 
Return(lRet)                          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	   ³HS_M35DES ³ Autor ³Jose Orfeu             ³ Data ³12/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ LANCAMENTO DAS DESPESAS                             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - Alias do Arquivo                       									  ³±±
±±³          ³ ExpN02 - Nr. do registro                        									  ³±±
±±³          ³ ExpN03 - Opcao Selecionada (Gerar Fatura ou Excluir)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno 	 ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ HSPAHM35 											                                    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function HS_M35DES(cAlias, nReg, nOpc)   //DESPESAS
 Local aArea	:= GetArea()

 DbSelectArea("GCY")
 DbSetOrder(1)
 If !dbSeek(xFilial("GCY") + GAV->GAV_REGATE)
  HS_MsgInf(STR0036, STR0014,STR0044) //"Registro de atendimento não encontrado. Chame o suporte."###"Atencao" //"LANCAMENTO DAS DESPESAS"
 Else
 	HS_CtrlM24({GCY->GCY_ATENDI, GCY->GCY_REGATE, "P", 7, cGcsCodLoc, ""})
 EndIf

 RestArea(aArea)
Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      ATIVA FILTRO DO BROWSE                                             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FS_FilM35(cPerg, lSetFilter)
 Local lRet     := .F.
 Local oObjMBrw := ""

 Default lSetFilter := .T.
 
 oObjMBrw           := IIf(lSetFilter, GetObjBrow(), Nil) 

 DbSelectArea("GAV")
 DbSetOrder(1)
 DbGoTop()
 
 If (lRet := Pergunte(cPerg, .T.))
  cSetPerg   := MV_PAR01
  cGcsCodLoc := MV_PAR01
  cGcsTipLoc := "4"
  cFilM35    := "GAV_FILIAL = '" + xFilial("GAV") + "' AND GAV_STATUS = '1'"
  If !EMPTY(MV_PAR02)
   cFilM35 := cFilM35 + " AND GAV_DATATE = '" + DTOS(MV_PAR02) + "'"
  EndIf
  If !EMPTY(MV_PAR03)
   cFilM35 := cFilM35 + " AND GAV_CODCRM = '" + MV_PAR03 + "'"
  EndIf
  If !EMPTY(MV_PAR04)
   cFilM35 := cFilM35 + " AND GAV_REGGER = '" + MV_PAR04 + "'"
  EndIf
  
  If lSetFilter
   SetMBTopFilter("GAV", cFilM35)
   oObjMBrw:GoTop()
   oObjMBrw:Refresh()
  EndIf

 EndIf
Return(lRet)

/******************************************************************************************************************/
FUNCTION HS_VALM35(cParam01, cSector, cFrase)
 Local lRet  := .F.
 Local aArea := GetArea()
 
 IF HS_VLDCSET(cParam01, "", cSector, cFrase)
  cGcsCodLoc := MV_PAR01
//		cGAVTipo			:= Iif(GCS->GCS_TIPLOC == "4", "2/5/6", "")
  lRet       := .T.
 EndIf
 
 RestArea(aArea)
Return(lRet)
                                                                                                                    
/******************************************************************************************************************/
Function HS_M35LEG()
 BrwLegenda(STR0009, STR0038, {{"BR_VERDE"   , STR0039}, ; //"Legenda"###"Centro Cirurgico"###"Ambulatorio"
                                            {"BR_AMARELO" , STR0038}, ; //"Centro Cirurgico"
                              						        {"BR_AZUL"    , STR0040}, ; //"Postos de Enfermagem"
                              						        {"BR_VERMELHO", STR0041}, ; //"U.T.I."
                              						        {"BR_BRANCO"  , STR0048}, ; //"Espera"
                  						               	    {"BR_CINZA"   , STR0042}})  //"Bercario"

Return(Nil)                      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      CHAMA ROTINA PARA IMPRIMIR AS FICHAS DE ATENDIMENTO                ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function HS_RelM35(cAlias, nReg, nOpc)  
 Local aArea := GetArea()
 
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + GAV->GAV_CODLOC))
  HSPAHP44(.F.,GAV->GAV_CODLOC)
 EndIf 
 
 RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      LIBERA LEITO DO CENTRO CIRURGICO                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function HS_LibLCC(cSetor, cQuarto, cLeito, cRegAte)
 Local aArea := GetArea()
 
 DbSelectArea("GAV")
 DbSetOrder(1)  //GAV_FILIAL+GAV_CODLOC+GAV_QUARTO+GAV_LEITO
 DbSeek(xFilial("GAV") + cSetor + cQuarto + cLeito)
 
 HS_GrvMovH(cRegAte, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "1", dDataBase, Time(),,,,,,,,.F. )
 HS_GrvMovH(cRegAte, GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "2", dDataBase, Time(),,,,,,,,.F. )
 HS_GrvMovH(""     , GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "3", dDataBase, Time(),,,,,,,,.F. )
 HS_GrvMovH(""     , GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "4", dDataBase, Time(),,,,,,,,.F. )
 HS_GrvMovH(""     , GAV->GAV_CODLOC, GAV->GAV_QUARTO, GAV->GAV_LEITO, "5", dDataBase, Time(),,,,,,,,.F. )
 
 RestArea(aArea)
Return(.T.)

//Static Function FS_RefrBrw()
// Local  oObjMBrw := GetObjBrow()
//
// oObjMBrw:Refresh()
//
//Return()
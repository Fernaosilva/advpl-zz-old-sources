#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR087 ³ Autor ³ Tulio Cesar            ³ Data ³ 28.12.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Estatistica de atendimentos web/pos/remote e negacoes      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR087()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR087()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL dDataDe
LOCAL dDataAte

PRIVATE cNomeProg   := "PLSR087"
PRIVATE nCaracter   := 15
PRIVATE nLimite     := 132
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := "Estatistica de Autorizacoes Geradas e Negadas no Periodo"
PRIVATE cTitDem     := "Estatistica de Autorizacoes Geradas e Negadas no Periodo"
PRIVATE cDesc1      := "Estatistica de Autorizacoes Geradas e Negadas no Periodo"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BEA"
PRIVATE cPerg       := "PLR087"
PRIVATE nRel        := "PLSR087"
PRIVATE m_pag       := 1
PRIVATE aReturn     := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
Private cString     := "BEA"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros do relatorio (SX1)...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1() //nova pergunta...
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("PLR087",.T.)
dDataDe  := mv_par01
dDataAte := mv_par02

MsAguarde({|| R087Imp(dDataDe,dDataAte) }, cTitulo, "", .T.)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R087Imp  ³ Autor ³ Tulio Cesar           ³ Data ³ 28.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function R087Imp(dDataDe,dDataAte, lPainel, aDados)

LOCAL cSQL                 
LOCAL cNameBE2 := RetSQLName("BE2")
LOCAL cNameBEA := RetSQLName("BEA")
LOCAL cNameBXE := RetSQLName("BXE")
LOCAL cNameBXG := RetSQLName("BXG")
LOCAL cNameBXF := RetSQLName("BXF")
LOCAL cNameBEJ := RetSQLName("BEJ")
LOCAL cNameBE4 := RetSQLName("BE4")
LOCAL cNameBDS := RetSQLName("BDS")
LOCAL cNameBA5 := RetSQLName("BA5")
LOCAL cNameBEG := RetSQLName("BEG")
LOCAL cNameBEL := RetSQLName("BEL")
LOCAL aButtons := {}
LOCAL nTotal   := 0
LOCAL nPos
LOCAL aNegacoes := {}
Local i, j     

DEFAULT lPainel := .F.
DEFAULT aDados  := {}

aadd(aButtons,{"CLIENTE",{ || PLSR087NEG(dDataDe,dDataAte,aNegacoes) },"Negacoes X Quantidade"})
aadd(aButtons,{"RELATORIO",{ || PLSR087IM1(dDataDe,dDataAte,aDados) },"Imprimir"})

//PROVISORIO
If BXE->(FieldPos("BXE_TPGRV")) > 0
   TCSQLEXEC("UPDATE "+cNameBXE+" SET BXE_TPGRV = '2' WHERE BXE_NUMTER = ' ' AND BXE_TPGRV = ' '")
   TCSQLEXEC("UPDATE "+cNameBXE+" SET BXE_TPGRV = '3' WHERE BXE_TPGRV <> '2'")
Endif   

//Define super matriz que serao armazenado os resultados
aadd(aDados,{"Autorizacao SADT",0,0,0,0,0,0,0,0})
aadd(aDados,{"Liberacao",0,0,0,0,0,0,0,0})
aadd(aDados,{"Autorizacao Internacao",0,0,0,0,0,0,0,0})
aadd(aDados,{"Web",0,0,0,0,0,0,0,0})
aadd(aDados,{"POS",0,0,0,0,0,0,0,0})
aadd(aDados,{"Total Geral",0,0,0,0,0,0,0,0})
If !lPainel
	MsProcTXT("Totalizando SADT e Liberacoes emitidas...")
	ProcessMessages()
Endif	
//Emitidas SADT e Liberacao
cSQL := "SELECT COUNT(*) AS TOTREG, BEA_LIBERA FROM "+cNameBE2+", "+cNameBEA+" WHERE "
cSQL += "( BE2_FILIAL = '"+xFilial("BE2")+"' ) AND "
cSQL += "( BE2_DATPRO >= '"+dtos(dDataDe)+"' AND BE2_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( BE2_TPGRV = '1' ) AND "
cSQL += "( "+cNameBE2+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEA_FILIAL = '"+xFilial("BEA")+"' ) AND "
cSQL += "( BEA_OPEMOV = BE2_OPEMOV ) AND "
cSQL += "( BEA_ANOAUT = BE2_ANOAUT ) AND "
cSQL += "( BEA_MESAUT = BE2_MESAUT ) AND "
cSQL += "( BEA_NUMAUT = BE2_NUMAUT ) AND "
cSQL += "( "+cNameBEA+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BE2_STATUS = '1' ) "
cSQL += "GROUP BY BEA_LIBERA "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())

      If Empty(Trb->BEA_LIBERA) .Or. Trb->BEA_LIBERA == '0'
         aDados[1,2] := Trb->TOTREG //Guias SADT Emitidas
      Else
         aDados[2,2] := Trb->TOTREG //Liberacoes Emitidas
      Endif   

Trb->(DbSkip())
Enddo
Trb->(DbCloseArea())

If BXE->(FieldPos("BXE_TPGRV")) > 0
	If !lPainel
	   MsProcTXT("Totalizando Transacoes de POS e WEB negadas...")
	   ProcessMessages()
	Endif	   
   //POS e WEB negadas
   cSQL := "SELECT BXE_TPGRV, COUNT(*) TOTREG "
   cSQL += "FROM "+cNameBXE+","+cNameBXF+","+cNameBXG+" "
   cSQL += "WHERE  BXE_DATPRO BETWEEN '"+dtos(dDataDe)+"' AND '"+dtos(dDataAte)+"' AND "
   cSQL += "       BXG_CODCRI<>' ' AND "
   cSQL += "       BXG_CODSEQ=BXF_CODSEQ AND "
   cSQL += "       BXG_SEQMOV=BXF_SEQMOV AND "
   cSQL += "       BXE_CODSEQ=BXF_CODSEQ AND "
   cSQL += "       "+cNameBXF+".D_E_L_E_T_=' ' and "+cNameBXG+".D_E_L_E_T_=' ' AND "+cNameBXG+".D_E_L_E_T_=' ' AND "
   cSQL += " BXE_FILIAL = '"+xFilial("BXE")+"' AND "
   cSQL += " BXF_FILIAL = '"+xFilial("BXF")+"' AND "
   cSQL += " BXG_FILIAL = '"+xFilial("BXG")+"' "
   cSQL += "       GROUP BY BXE_TPGRV "

   PLSQuery(cSQL,"Trb")

   While ! Trb->(Eof())
         If     Trb->BXE_TPGRV == "2"
                aDados[4,4] := Trb->TOTREG //Web Negado
         ElseIf Trb->BXE_TPGRV == "3"
                aDados[5,4] := Trb->TOTREG //Pos Negado
         Endif
   Trb->(DbSkip())
   Enddo
   Trb->(DbCloseArea())
Endif

If !lPainel
	MsProcTXT("Totalizando Transacoes de Web emitidas...")
	ProcessMessages()
Endif	
//WEB Emitido
cSQL := "SELECT COUNT(*) QTDREG FROM "+cNameBE2+", "+cNameBEA+" WHERE "
cSQL += "( BE2_FILIAL = '"+xFilial("BE2")+"' ) AND "
cSQL += "( BE2_DATPRO >= '"+dtos(dDataDe)+"' AND BE2_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( BE2_TPGRV = '2' ) AND "
cSQL += "( "+cNameBE2+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEA_FILIAL = '"+xFilial("BEA")+"' ) AND "
cSQL += "( BEA_OPEMOV = BE2_OPEMOV ) AND "
cSQL += "( BEA_ANOAUT = BE2_ANOAUT ) AND "
cSQL += "( BEA_MESAUT = BE2_MESAUT ) AND "
cSQL += "( BEA_NUMAUT = BE2_NUMAUT ) AND "
cSQL += "( "+cNameBEA+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BE2_STATUS = '1' ) "
PLSQuery(cSQL,"Trb")

aDados[4,2] := Trb->QTDREG //Web Emitido

Trb->(DbCloseArea())

If !lPainel
	MsProcTXT("Totalizando Transacoes de POS emitidas...")
	ProcessMessages()
Endif	
//POS Emitido
cSQL := "SELECT COUNT(*) QTDREG FROM "+cNameBE2+", "+cNameBEA+" WHERE "
cSQL += "( BE2_FILIAL = '"+xFilial("BE2")+"' ) AND "
cSQL += "( BE2_DATPRO >= '"+dtos(dDataDe)+"' AND BE2_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( BE2_TPGRV = '3' ) AND "
cSQL += "( "+cNameBE2+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEA_FILIAL = '"+xFilial("BEA")+"' ) AND "
cSQL += "( BEA_OPEMOV = BE2_OPEMOV ) AND "
cSQL += "( BEA_ANOAUT = BE2_ANOAUT ) AND "
cSQL += "( BEA_MESAUT = BE2_MESAUT ) AND "
cSQL += "( BEA_NUMAUT = BE2_NUMAUT ) AND "
cSQL += "( "+cNameBEA+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BE2_STATUS = '1' ) "
PLSQuery(cSQL,"Trb")

aDados[5,2] := Trb->QTDREG //Pos Emitido

Trb->(DbCloseArea())  

If !lPainel
	MsProcTXT("Totalizando Transacoes de Autorizacoes de Internacoes Negadas...")
	ProcessMessages()
Endif	
//Internacoes autorizadas e negadas
cSQL := "SELECT COUNT(*) REGTOT, BEJ_STATUS FROM "+cNameBEJ+", "+cNameBE4+" WHERE "
cSQL += "( BEJ_FILIAL = '"+xFilial("BEJ")+"' ) AND "
cSQL += "( BE4_DATPRO >= '"+dtos(dDataDe)+"' AND BE4_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( "+cNameBE4+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BE4_FILIAL = '"+xFilial("BE4")+"' ) AND "
cSQL += "( BE4_CODOPE = BEJ_CODOPE ) AND "
cSQL += "( BE4_ANOINT = BEJ_ANOINT ) AND "
cSQL += "( BE4_MESINT = BEJ_MESINT ) AND "
cSQL += "( BE4_NUMINT = BEJ_NUMINT ) AND "
cSQL += "( "+cNameBEJ+".D_E_L_E_T_ = ' ' ) "
cSQL += "GROUP BY BEJ_STATUS "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())
     
      If Trb->BEJ_STATUS == "1"
         aDados[3,2] := Trb->REGTOT //Internacoes Autorizadas
      Else
         aDados[3,4] := Trb->REGTOT //Internacoes Negadas
      Endif   

Trb->(DbSkip())
Enddo

Trb->(DbCloseArea())                                    

If !lPainel
	MsProcTXT("Totalizando Transacoes negadas de Autorizacoes de SADT e Liberacoes...")
	ProcessMessages()
Endif	
//Negadas SADT e Liberacao
cSQL := "SELECT COUNT(*) AS TOTREG, BEA_LIBERA FROM "+cNameBE2+", "+cNameBEA+" WHERE "
cSQL += "( BE2_FILIAL = '"+xFilial("BE2")+"' ) AND "
cSQL += "( BE2_DATPRO >= '"+dtos(dDataDe)+"' AND BE2_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( BE2_TPGRV = '1' ) AND "
cSQL += "( "+cNameBE2+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEA_FILIAL = '"+xFilial("BEA")+"' ) AND "
cSQL += "( BEA_OPEMOV = BE2_OPEMOV ) AND "
cSQL += "( BEA_ANOAUT = BE2_ANOAUT ) AND "
cSQL += "( BEA_MESAUT = BE2_MESAUT ) AND "
cSQL += "( BEA_NUMAUT = BE2_NUMAUT ) AND "
cSQL += "( "+cNameBEA+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BE2_STATUS <> '1' ) "
cSQL += "GROUP BY BEA_LIBERA "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())

      If Empty(Trb->BEA_LIBERA) 
         aDados[1,4] := Trb->TOTREG //Guias SADT Emitidas
      Else
         aDados[2,4] := Trb->TOTREG //Liberacoes Emitidas
      Endif   

Trb->(DbSkip())
Enddo
Trb->(DbCloseArea())

If !lPainel
	MsProcTXT("Totalizando Autorizacoes Forcadas...")
	ProcessMessages()
Endif	
//Autorizacoes forcadas
cSQL := "SELECT BDS_ORIGEM, COUNT(*) REGTOT FROM "+cNameBDS+" WHERE "
cSQL += "(BDS_FILIAL = '"+xFilial("BDS")+"' ) AND "
cSQL += "(BDS_DATA >= '"+dtos(dDataDe)+"' AND BDS_DATA <= '"+dtos(dDataAte)+"') AND "
cSQL += "(D_E_L_E_T_ = ' ') AND BDS_CODPRO <> ' ' "
cSQL += "GROUP BY BDS_ORIGEM "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())

      If     Trb->BDS_ORIGEM == "1"
             aDados[1,6] := Trb->REGTOT
      ElseIf Trb->BDS_ORIGEM == "2"    
             aDados[2,6] := Trb->REGTOT
      ElseIf Trb->BDS_ORIGEM == "3"    
             aDados[3,6] := Trb->REGTOT
      Endif       

Trb->(DbSkip())
Enddo
Trb->(DbCloseArea())  

If !lPainel
	MsProcTXT("Totalizando Liberacoes Especiais...")
	ProcessMessages()
Endif	
//Liberacoes especiais...
cSQL := "SELECT BA5_NRGROR FROM "+cNameBA5+" WHERE "
cSQL += "BA5_FILIAL = '"+xFilial("BA5")+"' AND " 
cSQL += "BA5_DATAOP >= '"+dtos(dDataDe)+"' AND BA5_DATAOP <= '"+dtos(dDataAte)+"' AND "
cSQL += "D_E_L_E_T_ = ' ' "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())

      BE2->(DbSetOrder(1))
      If BE2->(DbSeek(xFilial("BE2")+Trb->BA5_NRGROR))
         BEA->(DbSetOrder(1))
         If BEA->(DbSeek(xFilial("BEA")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT)))
            If Empty(BEA->BEA_ANOINT)
               If BEA->BEA_LIBERA == "1"
                  aDados[2,8] ++
                  //Liberacao
               Else             
                  aDados[1,8] ++
                  //Autorizacao
               Endif   
            Else                
               aDados[3,8] ++
               //Autorizacao Internacao            
            Endif   
         Endif
      Endif

Trb->(DbSkip())
Enddo                  
Trb->(DbCloseArea())

//Listagem de Negacoes Internacoes
cSQL := "SELECT BXG_CODCRI, BXG_DESCRI, BXE_TPGRV, COUNT(*) QTDREG "
cSQL += "FROM "+cNameBXE+","+cNameBXF+","+cNameBXG+" "
cSQL += "WHERE "
cSQL += "( BXE_FILIAL = '"+xFilial("BXE")+"' ) AND "
cSQL += "( BXE_DATPRO BETWEEN '"+dtos(dDataDe)+"' AND '"+dtos(dDataAte)+"') AND "
cSQL += "( "+cNameBXE+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BXG_FILIAL = '"+xFilial("BXG")+"' ) AND "
cSQL += "( BXG_CODCRI <> ' ' ) AND "
cSQL += "( BXG_CODSEQ = BXF_CODSEQ ) AND "
cSQL += "( BXG_SEQMOV = BXF_SEQMOV ) AND "
cSQL += "( BXE_CODSEQ = BXF_CODSEQ ) AND "
cSQL += "( "+cNameBXG+".D_E_L_E_T_= ' ' ) AND "
cSQL += "( BXF_FILIAL = '"+xFilial("BXF")+"' ) AND "
cSQL += "( "+cNameBXF+".D_E_L_E_T_ = ' ' ) "
cSQL += "GROUP BY BXG_CODCRI, BXG_DESCRI, BXE_TPGRV "
cSQL += "ORDER BY QTDREG "

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof()) 

      If Trb->BXE_TPGRV == "2"
         nPos := Ascan(aNegacoes,{|x| x[2] == Trb->BXG_DESCRI})
         If nPos == 0
            aadd(aNegacoes,{Trb->BXG_CODCRI,Trb->BXG_DESCRI,Trb->QTDREG,0,0,0,0,0})
         Else
            aNegacoes[nPos,3] := Trb->QTDREG
         Endif   
      Else
         nPos := Ascan(aNegacoes,{|x| x[2] == Trb->BXG_DESCRI})
         If nPos == 0
            aadd(aNegacoes,{Trb->BXG_CODCRI,Trb->BXG_DESCRI,0,Trb->QTDREG,0,0,0,0})
         Else
            aNegacoes[nPos,4] := Trb->QTDREG
         Endif   
      Endif   
      
      nTotal += Trb->QTDREG

Trb->(DbSkip())
Enddo

Trb->(DbCloseArea())




//Listagem de Negacoes SADT e Liberacao
cSQL := "SELECT BEG_CODGLO, BEG_DESGLO, BEA_LIBERA FROM "+cNameBEG+", "+cNameBEA+" WHERE "
cSQL += "( BEG_FILIAL = '"+xFilial("BEG")+"' ) AND "
cSQL += "( BEA_DATPRO >= '"+dtos(dDataDe)+"' AND BEA_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( "+cNameBEG+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEG_CODGLO <> '   ' ) AND "
cSQL += "( BEA_FILIAL = '"+xFilial("BEA")+"' ) AND "
cSQL += "( BEA_OPEMOV = BEG_OPEMOV ) AND "
cSQL += "( BEA_ANOAUT = BEG_ANOAUT ) AND "
cSQL += "( BEA_MESAUT = BEG_MESAUT ) AND "
cSQL += "( BEA_NUMAUT = BEG_NUMAUT ) AND "
cSQL += "( "+cNameBEA+".D_E_L_E_T_ = ' ' )"

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())
        
      nPos := Ascan(aNegacoes,{|x|x[1] == Trb->BEG_CODGLO})
      
      If nPos > 0
         If Trb->BEA_LIBERA == "1"
            aNegacoes[nPos,6] ++
         Else
            aNegacoes[nPos,7] ++
         Endif   
      Else
         If Trb->BEA_LIBERA == "1"
            aadd(aNegacoes,{Trb->BEG_CODGLO,Trb->BEG_DESGLO,0,0,0,1,0,0})
         Else
            aadd(aNegacoes,{Trb->BEG_CODGLO,Trb->BEG_DESGLO,0,0,0,0,1,0})
         Endif   
      Endif       
      nTotal ++

Trb->(DbSkip())
Enddo
Trb->(DbCloseArea())

//Listagem de Criticas INTERNACAO        
cSQL := "SELECT BEL_CODGLO, BEL_DESGLO FROM "+cNameBEL+", "+cNameBE4+" WHERE "
cSQL += "( BEL_FILIAL = '"+xFilial("BEL")+"' ) AND "
cSQL += "( BE4_DATPRO >= '"+dtos(dDataDe)+"' AND BE4_DATPRO <= '"+dtos(dDataAte)+"' ) AND "
cSQL += "( "+cNameBEL+".D_E_L_E_T_ = ' ' ) AND "
cSQL += "( BEL_CODGLO <> '   ' ) AND "
cSQL += "( BE4_FILIAL = '"+xFilial("BE4")+"' ) AND "
cSQL += "( BE4_CODOPE = BEL_CODOPE ) AND "
cSQL += "( BE4_ANOINT = BEL_ANOINT ) AND "
cSQL += "( BE4_MESINT = BEL_MESINT ) AND "
cSQL += "( BE4_NUMINT = BEL_NUMINT ) AND "
cSQL += "( "+cNameBE4+".D_E_L_E_T_ = ' ' )"

PLSQuery(cSQL,"Trb")

While ! Trb->(Eof())
        
      nPos := Ascan(aNegacoes,{|x|x[1] == Trb->BEL_CODGLO})
      
      If nPos > 0
         aNegacoes[nPos,5] ++
      Else
         aadd(aNegacoes,{Trb->BEL_CODGLO,Trb->BEL_DESGLO,0,0,1,0,0,0})
      Endif       
      nTotal ++

Trb->(DbSkip())
Enddo
Trb->(DbCloseArea())

aNegacoes := aSort(aNegacoes,,,{|x,y| x[1] < y[1]})

For nPos := 1 To Len(aNegacoes)
    aNegacoes[nPos,8] := aNegacoes[nPos,3]+aNegacoes[nPos,4]+aNegacoes[nPos,5]+aNegacoes[nPos,6]+aNegacoes[nPos,7]
Next

aadd(aNegacoes,{"","",0,0,0,0,0,0})
aadd(aNegacoes,{"","Total",0,0,0,0,0,0})

aNegacoes[Len(aNegacoes),3] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[3] } ), nTotal } )
aNegacoes[Len(aNegacoes),4] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[4] } ), nTotal } )
aNegacoes[Len(aNegacoes),5] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[5] } ), nTotal } )
aNegacoes[Len(aNegacoes),6] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[6] } ), nTotal } )
aNegacoes[Len(aNegacoes),7] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[7] } ), nTotal } )
aNegacoes[Len(aNegacoes),8] := Eval( { || nTotal := 0 , aEval(aNegacoes,{|x| nTotal += x[8] } ), nTotal } )

aDados[6,2] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[2] } ), nTotal } )
aDados[6,4] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[4] } ), nTotal } )
aDados[6,6] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[6] } ), nTotal } )
aDados[6,8] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[8] } ), nTotal } )

aDados[1,3] := (aDados[1,2]*100)/aDados[6,2]
aDados[2,3] := (aDados[2,2]*100)/aDados[6,2]
aDados[3,3] := (aDados[3,2]*100)/aDados[6,2]
aDados[4,3] := (aDados[4,2]*100)/aDados[6,2]
aDados[5,3] := (aDados[5,2]*100)/aDados[6,2]

aDados[1,5] := (aDados[1,4]*100)/aDados[6,4]
aDados[2,5] := (aDados[2,4]*100)/aDados[6,4]
aDados[3,5] := (aDados[3,4]*100)/aDados[6,4]
aDados[4,5] := (aDados[4,4]*100)/aDados[6,4]
aDados[5,5] := (aDados[5,4]*100)/aDados[6,4]

aDados[1,7] := (aDados[1,6]*100)/aDados[6,6]
aDados[2,7] := (aDados[2,6]*100)/aDados[6,6]
aDados[3,7] := (aDados[3,6]*100)/aDados[6,6]
aDados[4,7] := (aDados[4,6]*100)/aDados[6,6]
aDados[5,7] := (aDados[5,6]*100)/aDados[6,6]

aDados[1,9] := (aDados[1,8]*100)/aDados[6,8]
aDados[2,9] := (aDados[2,8]*100)/aDados[6,8]
aDados[3,9] := (aDados[3,8]*100)/aDados[6,8]
aDados[4,9] := (aDados[4,8]*100)/aDados[6,8]
aDados[5,9] := (aDados[5,8]*100)/aDados[6,8]
                 
aDados[6,3] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[3] } ), nTotal } )
aDados[6,5] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[5] } ), nTotal } )
aDados[6,7] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[7] } ), nTotal } )
aDados[6,9] := Eval( { || nTotal := 0 , aEval(aDados,{|x| nTotal += x[9] } ), nTotal } )

For i := 1 To Len(aDados[6])

    If StrZero(i, 1, 0) $ "3,5,7,9"    
       nTotal := 100 - aDados[6, i] 
       If nTotal <> 0
          aDados[6, i] += nTotal
          For j := 1 To Len(aDados) - 1
              If aDados[j, i] > 0
                 aDados[j, i] += nTotal
                 Exit
              EndIf
          Next j
       EndIf
    EndIf
    
Next i

If !lPainel
	PLSCRIGEN(aDados,{ {"Processo","@C ",60} , ;
                    {"Qtd Emitida","999999",40} ,;
                    {"%","@E 999.999",20} ,;
                    {"Qtd Negada","999999",40} ,;
                    {"%","@E 999.999",20} ,;
                    {"Qtd Forcada","999999",40} ,;
                    {"%","@E 999.999",20} ,;
                    {"Qtd Lib.Esp.","999999",40} ,;
                    {"%","@E 999.999",20}},;
                    "Estatistica por EVENTO de Processos do Dia "+dtoc(dDataDe)+" ao Dia "+dtoc(dDataAte),;
                    .F.,;
                    nil,;
                    nil,;
                    aButtons)
Endif
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Tulio Cesar          ³ Data ³ 28.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1()
LOCAL aRegs	:=	{}
LOCAL cPerg := "PLR087"

aadd(aRegs,{cPerg,"01","Data De"           		,"","","mv_ch1","D",8	,0,0,"G","","mv_par01",""          		,"","","","",""               	,"","","","",""              	,"","","","",""       	,"","","","","","","","",""   	,""})
aadd(aRegs,{cPerg,"02","Data Ate"         		,"","","mv_ch2","D",8	,0,0,"G","","mv_par01",""          		,"","","","",""               	,"","","","",""              	,"","","","",""       	,"","","","","","","","",""   	,""})

PlsVldPerg( aRegs )
aRegs := {}
    
Return






Function PLSR087NEG(dDataDe,dDataAte,aNegacoes)
LOCAL aButtons := {}
aadd(aButtons,{"RELATORIO",{ || PLSR087IM2(dDataDe,dDataAte,aNegacoes) },"Imprimir"})
PLSCRIGEN(aNegacoes,{ {"Critica","@C ",20} , ;
                    {"Descricao","@C",180} ,;
                    {"Web","@E 999999",20} ,;
                    {"POS","@E 999999",20} ,;
                    {"Internacao","@E 999999",30} ,;
                    {"Liberacoes","@E 999999",30} ,;
                    {"Aut.SADT","@E 999999",30} ,;
                    {"Total","@E 999999",30} },;
                    "Estatistica de Negacoes do Dia "+dtoc(dDataDe)+" ao Dia "+dtoc(dDataAte),.F.,nil,nil,aButtons)

Return




Function PLSR087IM1(dDataDe,dDataAte,aDados)

   Local i, nLin
   
   nLin := 80

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Chama SetPrint                                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nRel := SetPrint(cAlias,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,cTamanho,{},.F.,.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a operacao                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  nLastKey  == 27
       Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif

   For i := 1 To Len(aDados)
  
       fSomaLin(@nLin, ;
                "Estatistica por EVENTO de Processos do Dia " + DtoC(dDataDe) + " ao Dia " + DtoC(dDataAte), ;
                "Processo                         Qtd Emit   % Qtd Emit   Qtd Neg   % Qtd Neg   Qtd Forc   % Qtd Forc   Qtd Liber   % Qtd Liber",;
                "", ;
                1)
       @ nLin,  0 pSay PadR(aDados[i, 1], 30)                 // Processo
       @ nLin, 34 pSay Transform(aDados[i, 2], "@E 999,999")  // Qtd Emitida
       @ nLin, 46 pSay Transform(aDados[i, 3], "@E 999.999%") // % Qtd Emitida       
       @ nLin, 57 pSay Transform(aDados[i, 4], "@E 999,999")  // Qtd Negada
       @ nLin, 68 pSay Transform(aDados[i, 5], "@E 999.999%") // % Qtd Negada       
       @ nLin, 80 pSay Transform(aDados[i, 6], "@E 999,999")  // Qtd Forcada
       @ nLin, 92 pSay Transform(aDados[i, 7], "@E 999.999%") // % Qtd Forcada
       @ nLin,105 pSay Transform(aDados[i, 8], "@E 999,999")  // Qtd Lib Esp
       @ nLin,118 pSay Transform(aDados[i, 9], "@E 999.999%") // % Qtd Lib Esp  
       
   Next i

   Roda(0,"","M")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Finaliza a execucao do relatorio...                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   SET DEVICE TO SCREEN

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se impressao em disco, chama o gerenciador de impressao...          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(nRel)
   Endif

   MS_FLUSH()

Return

Function PLSR087IM2(dDataDe,dDataAte,aNegacoes)

   Local i, nLin
   
   nLin := 80

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Chama SetPrint                                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nRel := SetPrint(cAlias,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,cTamanho,{},.F.,.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a operacao                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  nLastKey  == 27
       Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif

   For i := 1 To Len(aNegacoes)
                 
       If ! Empty(aNegacoes[i, 2])
          fSomaLin(@nLin, ;
                   "Estatistica de Negacoes do Dia " + DtoC(dDataDe) + " ao Dia " + DtoC(dDataAte), ;
                   "Crit Descricao                                                                 WEB       POS     Inter     Liber  Aut SADT     Total",;
                   "", ;
                   IIf(aNegacoes[i, 2] == "Total",2,1))
          @ nLin,  0 pSay aNegacoes[i, 1]                          // Critica
          @ nLin,  5 pSay PadR(aNegacoes[i, 2], 69)                // Descricao
          @ nLin, 75 pSay Transform(aNegacoes[i, 3], "@E 999,999") // Web
          @ nLin, 85 pSay Transform(aNegacoes[i, 4], "@E 999,999") // POS
          @ nLin, 95 pSay Transform(aNegacoes[i, 5], "@E 999,999") // Internacao
          @ nLin,105 pSay Transform(aNegacoes[i, 6], "@E 999,999") // Liberacoes
          @ nLin,115 pSay Transform(aNegacoes[i, 7], "@E 999,999") // Aut. SADT
          @ nLin,125 pSay Transform(aNegacoes[i, 8], "@E 999,999") // Total
       EndIf
       
   Next i

   Roda(0,"","M")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Finaliza a execucao do relatorio...                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   SET DEVICE TO SCREEN

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se impressao em disco, chama o gerenciador de impressao...          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(nRel)
   Endif

   MS_FLUSH()

Return

/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ fSomaLin      ³ Autor ³ Sandro Hoffman     ³ Data ³ 28.11.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Soma "n" Linhas a variavel "nLin" e verifica limite da pagina  ³±±
±±³           ³ para impressao do cabecalho                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fSomaLin(nLin, Titulo, Cabec1, Cabec2, nLinSom)

   nLin += nLinSom
   If nLin > 58
      nLin := Cabec(Titulo,Cabec1,Cabec2,cNomeProg,cTamanho,IIf(aReturn[4]==1,15,18)) + 1
   EndIf

Return
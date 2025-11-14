#INCLUDE "PROTHEUS.CH"
#INCLUDE "CTBXSAL.CH"
#include "tbiconn.ch"

STATIC __aTmpTCFil	:= {}
STATIC lFWCodFil 	:= FindFunction("FWCodFil")

STATIC aCubsCTB
Static lCtbIsCube 	:= FindFunction("CtbIsCube")
Static __cArqEnt
//AMARRACAO    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SldAntCTU ³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recupera saldo anterior a data inicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SLDANTCTU(cIdent,cCodigo,dData,cMoeda,cTpSald,cFilX)  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Identificador				                      ³±±
±±³          ³ ExpC2 = Codigo da Entidade                                 ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpC5 = Filial                                         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SLDANTCTU(cIdent,cCodigo,dData,cMoeda,cTpSald,cFilx)
                                                                           
Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0	//Saldo anterior Debito  por Entidade
Local nAntCrd		:= 0	//Saldo anterior Credito por Entidade
Local nRecnoAnt		:= 0                                
Local bCond			:= {||.F.}

#IFDEF TOP
	Local cAliasCTU 	:= ""   		
	Local cOrderCTU 	:= ""
	Local cQuery		:= ""	
#ENDIF                                          

If cFilX == Nil
	cFilX := xFilial("CTU")
EndIf

#IFDEF TOP                             
	If TcSrvType() != "AS/400"                     		
		cOrderCTU := SqlOrder(indexKey())
		cAliasCTU := "cAliasCTU"   		

		cQuery := "SELECT CTU_DATA, CTU_ATUDEB, CTU_ATUCRD "
		cQuery += "FROM "+RetSqlName("CTU")+" CTU "
		cQuery += "WHERE CTU.CTU_FILIAL ='"+cFilX+"' AND "
		cQuery += "CTU.CTU_MOEDA ='"+cMoeda+"' AND "
		cQuery += "CTU.CTU_TPSALD ='"+cTpSald+"' AND "
		cQuery += "CTU.CTU_CODIGO='"+cCodigo+"' AND "
		cQuery += "CTU.CTU_IDENT='"+cIdent+"' AND "			
		cQuery += "CTU.D_E_L_E_T_ = ' ' AND "				
		cQuery += "CTU.CTU_DATA = (SELECT MAX(CTU_DATA) "
		cQuery += "FROM "+RetSqlName("CTU")+" CTU2 "
		cQuery += "WHERE CTU2.CTU_FILIAL ='"+cFilX+"' AND "			
		cQuery += "CTU2.CTU_MOEDA = '"+cMoeda+"' AND "	 
		cQuery += "CTU2.CTU_TPSALD = '"+cTpSald+"' AND "					
		cQuery += "CTU2.CTU_CODIGO='"+cCodigo+"' AND "			 
		cQuery += "CTU2.CTU_IDENT='"+cIdent+"' AND "
		cQuery += "CTU2.CTU_DATA < '"+DTOS(dData)+"' AND "		 
		cQuery += "CTU2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)		   
	
		If ( Select ( "cAliasCTU" ) <> 0 )
			dbSelectArea ( "cAliasCTU" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCTU,.T.,.F.)
		nAntDeb 	:= (cAliasCTU)->CTU_ATUDEB
		nAntCrd 	:= (cAliasCTU)->CTU_ATUCRD			
		
		dbCloseArea()
		dbSelectArea("CTU")	                     
			
		If ( Select ( "AliasCTU" ) <> 0 )
			dbSelectArea ( "AliasCTU" )
			dbCloseArea ()
		Endif			                          
	Else
#ENDIF  //Se nao for TOP CONNECT	
	// Procura saldo anterior -> Para recalculo
	bCond	:= {||(cFilX+cIdent+cMoeda+cTpSald+cCodigo) == (CTU->CTU_FILIAL+CTU->CTU_IDENT+CTU->CTU_MOEDA+CTU->CTU_TPSALD+ CTU->CTU_CODIGO) .And. ;
				(!Bof() .And. !Eof())}
					
	dbSkip(-1)	
	If  Eval(bCond)		
		If CTU->CTU_ATUDEB <> 0 .Or. CTU->CTU_ATUCRD <> 0 
			nAntDeb 	:= CTU->CTU_ATUDEB
			nAntCrd 	:= CTU->CTU_ATUCRD		
		Else		        
			nRecnoAnt	:= Recno()		
			While Eval(bCond) .And. CTU->CTU_ATUDEB == 0 .And. CTU->CTU_ATUCRD == 0                    
					dbSkip(-1)
			End		
			If Eval(bCond)
				nAntDeb 	:= CTU->CTU_ATUDEB
				nAntCrd 	:= CTU->CTU_ATUCRD								
			EndIf                                                        
			dbGoto(nRecnoAnt)
		EndIf		
	Else
		nAntDeb	:= 0                                                  
		nAntCrd	:= 0
	EndIf
	If (!Bof())
		dbSkip()
	EndIf

#IFDEF TOP
Endif
#ENDIF

RestArea(aSaveArea)

Return{nAntDeb,nAntCrd}    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SldAntCTV ³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recupera saldo anterior a data inicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SLDANTCTV(cCusto,cItem,dData,cMoeda,cTpSald,cFilX)  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Centro de Custo                                    ³±±
±±³          ³ ExpC2 = Item Contabil                                      ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpC5 = Filial                                         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SLDANTCTV(cCusto,cItem,dData,cMoeda,cTpSald,cFilx)
                                                                           
Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0	//Saldo anterior Debito  C.Custo/Item
Local nAntCrd		:= 0	//Saldo anterior Credito C.Custo/Item
Local nRecnoAnt		:= 0
Local bCond			:= {||.F.}

#IFDEF TOP
	Local cAliasCTV 	:= ""   		
	Local cOrderCTV 	:= ""
	Local cQuery		:= ""	
#ENDIF
If cFilX == Nil
	cFilX := xFilial("CTV")
EndIf

#IFDEF TOP                             
	If TcSrvType() != "AS/400"                     		
		cOrderCTV := SqlOrder(indexKey())
		cAliasCTV := "cAliasCTV"   		

		cQuery := "SELECT CTV_DATA, CTV_ATUDEB, CTV_ATUCRD "
		cQuery += "FROM "+RetSqlName("CTV")+" CTV "
		cQuery += "WHERE CTV.CTV_FILIAL ='"+cFilX+"' AND "
		cQuery += "CTV.CTV_MOEDA ='"+cMoeda+"' AND "
		cQuery += "CTV.CTV_TPSALD ='"+cTpSald+"' AND "
		cQuery += "CTV.CTV_CUSTO='"+cCusto+"' AND "			
		cQuery += "CTV.CTV_ITEM='"+cItem+"' AND "
		cQuery += "CTV.D_E_L_E_T_ = ' ' AND "				
		cQuery += "CTV.CTV_DATA = (SELECT MAX(CTV_DATA) "
		cQuery += "FROM "+RetSqlName("CTV")+" CTV2 "
		cQuery += "WHERE CTV2.CTV_FILIAL ='"+cFilX+"' AND "			
		cQuery += "CTV2.CTV_MOEDA = '"+cMoeda+"' AND "	 
		cQuery += "CTV2.CTV_TPSALD = '"+cTpSald+"' AND "					
		cQuery += "CTV2.CTV_CUSTO='"+cCusto+"' AND "			 
		cQuery += "CTV2.CTV_ITEM='"+cItem+"' AND "
		cQuery += "CTV2.CTV_DATA < '"+DTOS(dData)+"' AND "		 
		cQuery += "CTV2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)		   
		
		If ( Select ( "cAliasCTV" ) <> 0 )
			dbSelectArea ( "cAliasCTV" )
			dbCloseArea ()
		Endif

	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCTV,.T.,.F.)
		nAntDeb 	:= (cAliasCTV)->CTV_ATUDEB
		nAntCrd 	:= (cAliasCTV)->CTV_ATUCRD			
		
		dbCloseArea()
		dbSelectArea("CTV")	                     
			
		If ( Select ( "AliasCTV" ) <> 0 )
			dbSelectArea ( "AliasCTV" )
			dbCloseArea ()
		Endif			
	Else
#ENDIF	//Se nao for TopConnect
   	
	// Procura saldo anterior -> Para recalculo
	bCond	:= {||(xFilial()+cMoeda+cTpSald+cItem+cCusto) == 	(CTV->CTV_FILIAL+CTV->CTV_MOEDA+CTV->CTV_TPSALD+ CTV->CTV_ITEM+CTV->CTV_CUSTO) .And.;
				(!Bof() .And. !Eof())}
	
	dbSkip(-1)
	If Eval(bCond)                                         
		If CTV->CTV_ATUDEB <> 0 .Or. CTV->CTV_ATUCRD <> 0 	
			nAntDeb 	:= CTV->CTV_ATUDEB
			nAntCrd 	:= CTV->CTV_ATUCRD			
		Else                              
			nRecnoAnt	:= Recno()		
			While Eval(bCond) .And. CTV->CTV_ATUDEB == 0 .And. CTV->CTV_ATUCRD == 0                    
					dbSkip(-1)
			End		
			If Eval(bCond)
				nAntDeb 	:= CTV->CTV_ATUDEB
				nAntCrd 	:= CTV->CTV_ATUCRD								
			EndIf                                                        
			dbGoto(nRecnoAnt)
		EndIf				
	Else
		nAntDeb	:= 0
		nAntCrd	:= 0
	EndIf
	If (!Bof())
		dbSkip()
	EndIf	
	
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)

Return{nAntDeb,nAntCrd}                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SldAntCTW ³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recupera saldo anterior a data inicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SLDANTCTW(cClVl,cCusto,dData,cMoeda,cTpSald,cFilX)  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Classe de valor                                    ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpC5 = Filial                                         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SLDANTCTW(cClVl,cCusto,dData,cMoeda,cTpSald,cFilx)
                                                                           
Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0	//Saldo anterior Debito  Cl.Valor/ C.Custo
Local nAntCrd		:= 0	//Saldo anterior Credito Cl.Valor/ C.Custo
Local nRecnoAnt		:= 0
Local bCond			:= {||.F.}

#IFDEF TOP
	Local cAliasCTW 	:= ""   		
	Local cOrderCTW 	:= ""	
	Local cQuery		:= ""	
#ENDIF
If cFilX == Nil
	cFilX := xFilial("CTW")
EndIf

#IFDEF TOP                             
	If TcSrvType() != "AS/400"                     		
		cOrderCTW := SqlOrder(indexKey())
		cAliasCTW := "cAliasCTW"   		

		cQuery := "SELECT CTW_DATA, CTW_ATUDEB, CTW_ATUCRD "
		cQuery += "FROM "+RetSqlName("CTW")+" CTW "
		cQuery += "WHERE CTW.CTW_FILIAL ='"+cFilX+"' AND "
		cQuery += "CTW.CTW_MOEDA ='"+cMoeda+"' AND "
		cQuery += "CTW.CTW_TPSALD ='"+cTpSald+"' AND "
		cQuery += "CTW.CTW_CLVL='"+cClVl+"' AND "
		cQuery += "CTW.CTW_CUSTO='"+cCusto+"' AND "			
		cQuery += "CTW.D_E_L_E_T_ = ' ' AND "				
		cQuery += "CTW.CTW_DATA = (SELECT MAX(CTW_DATA) "
		cQuery += "FROM "+RetSqlName("CTW")+" CTW2 "
		cQuery += "WHERE CTW2.CTW_FILIAL ='"+cFilX+"' AND "			
		cQuery += "CTW2.CTW_MOEDA = '"+cMoeda+"' AND "	 
		cQuery += "CTW2.CTW_TPSALD = '"+cTpSald+"' AND "					
		cQuery += "CTW2.CTW_CUSTO='"+cCusto+"' AND "			 
		cQuery += "CTW2.CTW_CLVL='"+cClVl+"' AND "
		cQuery += "CTW2.CTW_DATA < '"+DTOS(dData)+"' AND "		 
		cQuery += "CTW2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cAliasCTW" ) <> 0 )
			dbSelectArea ( "cAliasCTW" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCTW,.T.,.F.)
		nAntDeb 	:= (cAliasCTW)->CTW_ATUDEB
		nAntCrd 	:= (cAliasCTW)->CTW_ATUCRD			
	
		dbCloseArea()
		dbSelectArea("CTW")	                     
		
		If ( Select ( "AliasCTW" ) <> 0 )
			dbSelectArea ( "AliasCTW" )
			dbCloseArea ()
		Endif			
	Else	
#ENDIF	//Se nao for TopConnect   	
	// Procura saldo anterior -> Para recalculo
	bCond	:= {||(xFilial()+cMoeda+cTpSald+cClVl+cCusto) == (CTW->CTW_FILIAL+CTW->CTW_MOEDA+CTW->CTW_TPSALD+;
				 CTW->CTW_CLVL+CTW->CTW_CUSTO) .And.;
				(!Bof() .And. !Eof())}
				
	dbSkip(-1)
	If 	Eval(bCond)                                        
		If CTW->CTW_ATUDEB <> 0 .Or. CTW->CTW_ATUCRD <> 0 	
			nAntDeb 	:= CTW->CTW_ATUDEB
			nAntCrd 	:= CTW->CTW_ATUCRD
		Else
			nRecnoAnt	:= Recno()		
			While Eval(bCond) .And. CTW->CTW_ATUDEB == 0 .And. CTW->CTW_ATUCRD == 0                    
					dbSkip(-1)
			End		
			If Eval(bCond)
				nAntDeb 	:= CTW->CTW_ATUDEB
				nAntCrd 	:= CTW->CTW_ATUCRD								
			EndIf                                                        
			dbGoto(nRecnoAnt)
		EndIf				
	Else
		nAntDeb	:= 0
		nAntCrd	:= 0
	EndIf
	If (!Bof())
		dbSkip()
	EndIf                      
	
#IFDEF TOP	
	EndIf
#ENDIF

RestArea(aSaveArea)

Return{nAntDeb,nAntCrd}                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SldAntCTX ³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recupera saldo anterior a data inicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SLDANTCTX(cClVl,cItem,dData,cMoeda,cTpSald,cFilX)  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Classe de valor                                    ³±±
±±³          ³ ExpC2 = Item                                               ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpC5 = Filial                                         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SLDANTCTX(cClVl,cItem,dData,cMoeda,cTpSald,cFilx)
                                                                           
Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0	//Saldo anterior Debito  Cl.Valor/ Item
Local nAntCrd		:= 0	//Saldo anterior Credito Cl.Valor/ Item
Local nRecnoAnt		:= 0
Local bCond			:= {||.F.}         

#IFDEF TOP                             
	Local cQuery		:= ""
	Local cOrderCTX 	:= ""
	Local cAliasCTX 	:= ""   		
#ENDIF

If cFilX == Nil
	cFilX := xFilial("CTX")
EndIf

#IFDEF TOP                             
	If TcSrvType() != "AS/400"                     		
		cOrderCTX := SqlOrder(indexKey())
		cAliasCTX := "cAliasCTX"   		

		cQuery := "SELECT CTX_DATA, CTX_ATUDEB, CTX_ATUCRD "
		cQuery += "FROM "+RetSqlName("CTX")+" CTX "
		cQuery += "WHERE CTX.CTX_FILIAL ='"+cFilX+"' AND "
		cQuery += "CTX.CTX_MOEDA ='"+cMoeda+"' AND "
		cQuery += "CTX.CTX_TPSALD ='"+cTpSald+"' AND "
		cQuery += "CTX.CTX_CLVL='"+cClVl+"' AND "
		cQuery += "CTX.CTX_ITEM='"+cItem+"' AND "			
		cQuery += "CTX.D_E_L_E_T_ = ' ' AND "				
		cQuery += "CTX.CTX_DATA = (SELECT MAX(CTX_DATA) "
		cQuery += "FROM "+RetSqlName("CTX")+" CTX2 "
		cQuery += "WHERE CTX2.CTX_FILIAL ='"+cFilX+"' AND "			
		cQuery += "CTX2.CTX_MOEDA = '"+cMoeda+"' AND "	 
		cQuery += "CTX2.CTX_TPSALD = '"+cTpSald+"' AND "					
		cQuery += "CTX2.CTX_CLVL='"+cClVl+"' AND "			 
		cQuery += "CTX2.CTX_ITEM='"+cItem+"' AND "
		cQuery += "CTX2.CTX_DATA < '"+DTOS(dData)+"' AND "		 
		cQuery += "CTX2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cAliasCTX" ) <> 0 )
			dbSelectArea ( "cAliasCTX" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCTX,.T.,.F.)
		nAntDeb 	:= (cAliasCTX)->CTX_ATUDEB
		nAntCrd 	:= (cAliasCTX)->CTX_ATUCRD			
	
		dbCloseArea()
		dbSelectArea("CTX")	                     
			
		If ( Select ( "AliasCTX" ) <> 0 )
			dbSelectArea ( "AliasCTX" )
			dbCloseArea ()
		Endif			
	Else	//Se for AS/400
#ENDIF//Se nao for TopConnect

	bCond	:= {||(xFilial()+cMoeda+cTpSald+cItem+cClVl) == (CTX->CTX_FILIAL+CTX->CTX_MOEDA+CTX->CTX_TPSALD+CTX->CTX_ITEM+CTX->CTX_CLVL) .And.;
				(!Bof() .And. !Eof())}
				
	dbSkip(-1)
	If 	Eval(bCond)                                        
		If CTX->CTX_ATUDEB <> 0 .Or. CTX->CTX_ATUCRD <> 0 	
			nAntDeb 	:= CTX->CTX_ATUDEB
			nAntCrd 	:= CTX->CTX_ATUCRD
		Else
			nRecnoAnt	:= Recno()		
			While Eval(bCond) .And. CTX->CTX_ATUDEB == 0 .And. CTX->CTX_ATUCRD == 0                    
					dbSkip(-1)
			End		
			If Eval(bCond)
				nAntDeb 	:= CTX->CTX_ATUDEB
				nAntCrd 	:= CTX->CTX_ATUCRD								
			EndIf                                                        
			dbGoto(nRecnoAnt)
		EndIf				
	Else
		nAntDeb	:= 0
		nAntCrd	:= 0
	EndIf
	If (!Bof())
		dbSkip()
	EndIf                        	
	
#IFDEF TOP
	EndIf	
#ENDIF

RestArea(aSaveArea)

Return{nAntDeb,nAntCrd}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SldAntCTY ³ Autor ³ Simone Mie Sato       ³ Data ³ 08.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recupera saldo anterior a data inicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SLDANTCTY(cClVl,cItem,cCusto,dData,cMoeda,cTpSald,cFilX)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cClVl 	= Classe de valor                                 ³±±
±±³          ³ cItem	= Item                                            ³±±
±±³          ³ cCusto	= Centro de Custo                                 ³±±
±±³          ³ dData	= Data do Lancamento Contabil                     ³±±
±±³          ³ cMoeda	= Moeda do Lancamento Contabil                    ³±±
±±³          ³ cTpSald	= Tipo do Saldo                               	  ³±±
±±³          ³ cFilX	= Filial                                       	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SLDANTCTY(cClVl,cItem,cCusto,dData,cMoeda,cTpSald,cFilx)
                                                                           
Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0	//Saldo anterior Debito  Cl.Valor/ Item
Local nAntCrd		:= 0	//Saldo anterior Credito Cl.Valor/ Item
Local nRecnoAnt		:= 0
Local bCond			:= {||.F.}         

#IFDEF TOP                             
	Local cQuery		:= ""
	Local cOrderCTY 	:= ""
	Local cAliasCTY 	:= ""   		
#ENDIF

If cFilX == Nil
	cFilX := xFilial("CTY")
EndIf

#IFDEF TOP                             
	If TcSrvType() != "AS/400"                     		
		cOrderCTY := SqlOrder(indexKey())
		cAliasCTY := "cAliasCTY"   		

		cQuery := "SELECT CTY_DATA, CTY_ATUDEB, CTY_ATUCRD "
		cQuery += "FROM "+RetSqlName("CTY")+" CTY "
		cQuery += "WHERE CTY.CTY_FILIAL ='"+cFilX+"' AND "
		cQuery += "CTY.CTY_MOEDA ='"+cMoeda+"' AND "
		cQuery += "CTY.CTY_TPSALD ='"+cTpSald+"' AND "
		cQuery += "CTY.CTY_CLVL='"+cClVl+"' AND "
		cQuery += "CTY.CTY_ITEM='"+cItem+"' AND "			
		cQuery += "CTY.CTY_CUSTO='"+cCusto+"' AND "					
		cQuery += "CTY.D_E_L_E_T_ = ' ' AND "				
		cQuery += "CTY.CTY_DATA = (SELECT MAX(CTY_DATA) "
		cQuery += "FROM "+RetSqlName("CTY")+" CTY2 "
		cQuery += "WHERE CTY2.CTY_FILIAL ='"+cFilX+"' AND "			
		cQuery += "CTY2.CTY_MOEDA = '"+cMoeda+"' AND "	 
		cQuery += "CTY2.CTY_TPSALD = '"+cTpSald+"' AND "					
		cQuery += "CTY2.CTY_CLVL='"+cClVl+"' AND "			 
		cQuery += "CTY2.CTY_ITEM='"+cItem+"' AND "
		cQuery += "CTY2.CTY_CUSTO='"+cCusto+"' AND "		
		cQuery += "CTY2.CTY_DATA < '"+DTOS(dData)+"' AND "		 
		cQuery += "CTY2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cAliasCTY" ) <> 0 )
			dbSelectArea ( "cAliasCTY" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCTY,.T.,.F.)
		nAntDeb 	:= (cAliasCTY)->CTY_ATUDEB
		nAntCrd 	:= (cAliasCTY)->CTY_ATUCRD			
	
		dbCloseArea()
		dbSelectArea("CTY")	                     
			
		If ( Select ( "AliasCTY" ) <> 0 )
			dbSelectArea ( "AliasCTY" )
			dbCloseArea ()
		Endif			
	Else//Se nao for TopConnect		
#ENDIF
                                               
	bCond	:= {||(xFilial()+cMoeda+cTpSald+cCusto+cItem+cClVl) == ;
					(CTY->CTY_FILIAL+CTY->CTY_MOEDA+CTY->CTY_TPSALD+;
					 CTY->CTY_CUSTO+CTY->CTY_ITEM+CTY->CTY_CLVL) .And.;
					(!Bof() .And. !Eof())}
	
	// Procura saldo anterior -> Para recalculo	
	dbSkip(-1)
	If 	Eval(bCond)
		If CTY->CTY_ATUDEB <> 0 .Or. CTY->CTY_ATUCRD <> 0
			nAntDeb 	:= CTY->CTY_ATUDEB
			nAntCrd 	:= CTY->CTY_ATUCRD
		Else
			nRecnoAnt	:= Recno()		
			While Eval(bCond) .And. CTY->CTY_ATUDEB == 0 .And. CTY->CTY_ATUCRD == 0                    
					dbSkip(-1)
			End		
			If Eval(bCond)
				nAntDeb 	:= CTY->CTY_ATUDEB
				nAntCrd 	:= CTY->CTY_ATUCRD								
			EndIf                                                        
			dbGoto(nRecnoAnt)
		EndIf						
	Else
		nAntDeb	:= 0
		nAntCrd	:= 0
	EndIf
	If (!Bof())
		dbSkip()
	EndIf
	
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)

Return{nAntDeb,nAntCrd}    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtGerPlan ³ Autor ³ Simone Mie Sato       ³ Data ³ 25.08.01          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes.                            |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 01-oMeter      = Controle da regua                                  ³±±
±±³          ³ 02-oText       = Controle da regua                                  ³±±
±±³          ³ 03-oDlg        = Janela                                             ³±±
±±³          ³ 04-lEnd        = Controle da regua -> finalizar                     ³±±
±±³          ³ 05-cArqTmp     = Arquivo temporario                                 ³±±
±±³          ³ 06-dDataIni    = Data Inicial de Processamento                      ³±±
±±³          ³ 07-dDataFim    = Data Final de Processamento                        ³±±
±±³          ³ 08-cAlias      = Alias do Arquivo                                   ³±±
±±³          ³ 09-cIdent      = Identificador do arquivo a ser processado          ³±±
±±³          ³ 10-cContaIni   = Conta Inicial                                      ³±±
±±³          ³ 11-cContaFim	= Conta Final                                          ³±±
±±³          ³ 12-cCCIni      = Centro de Custo Inicial                            ³±±
±±³          ³ 13-cCCFim      = Centro de Custo Final                              ³±±
±±³          ³ 14-cItemIni    = Item Inicial                                       ³±±
±±³          ³ 15-cItemFim    = Item Final                                         ³±±
±±³          ³ 16-cClvlIni    = Classe de Valor Inicial                            ³±±
±±³          ³ 17-cClvlFim    = Classe de Valor Final                              ³±±
±±³          ³ 18-cMoeda      = Moeda	                                            ³±±
±±³          ³ 19-cSaldos     = Tipos de Saldo a serem processados                 ³±±
±±³          ³ 20-aSetOfBook  = Matriz de configuracao de livros                   ³±±
±±³          ³ 21-cSegmento   = Indica qual o segmento sera filtrado               ³±±
±±³          ³ 22-cSegIni     = Conteudo Inicial do segmento                       ³±±
±±³          ³ 23-cSegFim     = Conteudo Final do segmento                         ³±±
±±³          ³ 24-cFiltSegm   = Filtra por Segmento   		                       ³±±
±±³          ³ 25-lNImpMov    = Se Imprime Entidade sem movimento                  ³±±
±±³          ³ 26-lImpConta   = Se Imprime Conta                                   ³±±
±±³          ³ 27-nGrupo      = Grupo                                              ³±±
±±³          ³ 28-cHeader     = Identifica qual a Entidade Principal               ³±±
±±³          ³ 29-lImpAntLP   = Se imprime lancamentos Lucros e Perdas             ³±±
±±³          ³ 30-dDataLP     = Data da ultima Apuracao de Lucros e Perdas         ³±±
±±³          ³ 31-nDivide     = Divide valores por (100,1000,1000000)              ³±±
±±³          ³ 32-lVlrZerado  = Grava ou nao valores zerados no arq temporario     ³±±
±±³          ³ 33-cFiltroEnt  = Entidade Gerencial que servira de filtro dentro    ³±±
±±³          ³                  de outra Entidade Gerencial. Ex.: Centro de Custo  ³±±
±±³          ³                  sendo filtrado por Item Contabil (CTH)             ³±±
±±³          ³ 34-cCodFilEnt  = Codigo da Entidade Gerencial utilizada como filtro ³±±
±±³          ³ 35-cSegmentoG  = Filtra por Segmento Gerencial (CC/Item ou ClVl)    ³±±
±±³          ³ 36-cSegIniG    = Segmento Gerencial Inicial                         ³±±
±±³          ³ 37-cSegFimG    = Segmento Gerencial Final                           ³±±
±±³          ³ 38-cFiltSegmG  = Segmento Gerencial Contido em                      ³±±
±±³          ³ 39-lUsGaap     = Se e Balancete de Conversao de moeda               ³±±
±±³          ³ 40-cMoedConv   = Moeda para a qual buscara o criterio de conversao  ³±±
±±³          ³                  no Pl.Contas                                       ³±±
±±³          ³ 41-cConsCrit   = Criterio de conversao utilizado: 1-Diario, 2-Medio,³±±
±±³          ³                  3-Mensal, 4-Informada, 5-Plano de Contas           ³±±
±±³          ³ 42-dDataConv   = Data de Conversao                                  ³±±
±±³          ³ 43-nTaxaConv   = Taxa de Conversao                                  ³±±
±±³          ³ 44-aGeren      = Matriz que armazena os compositores do Pl. Ger.    ³±±
±±³          ³ 			        para efetuar o filtro de relatorio.                ³±±
±±³          ³ 45-lImpMov     = Nao utilizado                                      ³±±
±±³          ³ 46-lImpSint    = Se atualiza sinteticas                             ³±±
±±³          ³ 47-cFilUSU     = Filtro informado pelo usuario                      ³±±
±±³          ³ 48-lRecDesp0   = Se imprime saldo anterior do periodo anterior      ³±±
±±³          ³                  zerado                                             ³±±
±±³          ³ 49-cRecDesp    = Grupo de receitas e despesas                       ³±±
±±³          ³ 50-dDtZeraRD   = Data de zeramento de receitas e despesas           ³±±
±±³          ³ 51-lImp3Ent    = Se e Balancete C.Custo / Conta / Item              ³±±
±±³          ³ 52-lImp4Ent    = Se e Balancete por CC x Cta x Item x Cl.Valor      ³±±
±±³          ³ 53-lImpEntGer  = Se e Balancete de Entidade (C.Custo/Item/Cl.Vlr    ³±±
±±³          ³                  por Entid. Gerencial)                              ³±±
±±³          ³ 54-lFiltraCC   = Se considera o filtro das perguntas para C.Custo   ³±±
±±³          ³ 55-lFiltraIt   = Se considera o filtro das perguntas para Item      ³±±
±±³          ³ 56-lFiltraCV   = Se considera o filtro das perguntas para Cl.Valor  ³±±
±±³          ³ 57-cMoedaDsc   = Codigo da moeda para descricao das entidades       ³±±
±±³          ³ 58-lMovPeriodo = Se imprime movimento do periodo anterior           ³±±
±±³          ³ 59-aSelFil     = Array de filiais                                   ³±±
±±³          ³ 60-dDtCorte    = Data de Corte para calculo do saldo anterior       ³±±
±±³          ³ 61-lPlGerSint  = Imprime visao gerencial sintetica? Padrao .F.      ³±±
±±³          ³ 62-lConsSaldo  = Consolida saldo ? Padrao .F.                       ³±±
±±³          ³ 63-lCompEnt    = Consolida saldo entre entidades? Padrao .F.        ³±±
±±³          ³ 64-cArqAux     = Arquivo auxiliar permitindo a recursividade        ³±±
±±³          ³ 65-lUsaNmVis   = Usa nome da visao gerencial ? Padrao .F.           ³±±
±±³          ³ 66-cNomeVis    = Nome da visao gerencial (retorno, passar por ref.) ³±±
±±³          ³ 67-lCttSint    = Indica se imprime ou não C.Custo Sintéticos	       ³±±
±±³          ³ 68-cQuadroCTB  = CODIGO DO QUADRO CONTABIL                          ³±±
±±³          ³ 69-aEntidades  = Array com as entidades de inicio e fim   	       ³±±
±±³          ³            Ex. {'Cta Ent. 05 Inicio','Cta. Ent. 05 Final'}  	       ³±±  
±±³          ³ 70-cCodEntidade= Codigo da Entidade                      	       ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTGerPlan(	oMeter,oText,oDlg,lEnd,cArqtmp,dDataIni,dDataFim,cAlias,cIdent,cContaIni,cContaFim,;
					cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,cSegmento,;
					cSegIni,cSegFim,cFiltSegm,lNImpMov,lImpConta,nGrupo,cHeader,lImpAntLP,dDataLP,;
					nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,;
					lUsGaap,cMoedConv,cConsCrit,dDataConv,nTaxaConv,aGeren,lImpMov,lImpSint,cFilUSU,lRecDesp0,;
					cRecDesp,dDtZeraRD,lImp3Ent,lImp4Ent,lImpEntGer,lFiltraCC,lFiltraIt,lFiltraCV,cMoedaDsc,;
					lMovPeriodo,aSelFil,dDtCorte,lPlGerSint,lConsSaldo,lCompEnt,cArqAux,lUsaNmVis,cNomeVis,lCttSint,;
					lTodasFil,cQuadroCTB,aEntidades,cCodEntidade,lDemDRE , dFinalA)

Local aTamConta		:= TAMSX3("CT1_CONTA")
Local aTamCtaRes	:= TAMSX3("CT1_RES")
Local aTamCC        := TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamItem  	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES")
Local aTamVal		:= TAMSX3("CT2_VALOR")

Local aCtbMoeda		:= {}
Local aSaveArea 	:= GetArea()
Local aCampos
Local cChave
Local nTamCta 		:= Len(CriaVar("CT1->CT1_DESC"+cMoeda))
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
Local nTamGrupo		:= Len(CriaVar("CT1->CT1_GRUPO"))
Local nDecimais		:= 0
Local cCodigo		:= ""
Local cCodGer		:= ""
Local cEntidIni		:= ""
Local cEntidFim		:= ""           
Local cEntidIni1	:= ""
Local cEntidFim1	:= ""
Local cEntidIni2	:= ""
Local cEntidFim2	:= ""
Local cArqTmp1		:= ""
Local cMascaraG 	:= ""
Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
Local lAtSldBase	:= Iif(GetMV("MV_ATUSAL")== "S",.T.,.F.) 
Local lAtSldCmp		:= Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.)
Local nInicio		:= Val(cMoeda)
Local nFinal		:= Val(cMoeda)
Local nCampoLP		:= 0
Local cFilDe		:= xFilial(cAlias)
Local cFilAte		:= xFilial(cAlias), nOrdem := 1
Local cCodMasc		:= ""
Local cMensagem		:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
Local nPos			:= 0
Local nCont			:= 0 
Local lTemQuery		:= .F.
Local nX
Local lCriaInd		:= .F.
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) 
Local lCT1EXDTFIM	:= CtbExDtFim("CT1")
Local lCTTEXDTFIM	:= CtbExDtFim("CTT")
Local lCTDEXDTFIM	:= CtbExDtFim("CTD")
Local lCTHEXDTFIM	:= CtbExDtFim("CTH")

Local nSlAntGap		:= 0	// Saldo Anterior
Local nSlAntGapD	:= 0	// Saldo anterior debito
Local nSlAntGapC	:= 0	// Saldo anterior credito	
Local nSlAtuGap		:= 0	// Saldo Atual           
Local nSlAtuGapD	:= 0	// Saldo Atual debito
Local nSlAtuGapC	:= 0	// Saldo Atual credito
Local nSlDebGap		:= 0	// Saldo Debito
Local nSlCrdGap		:= 0	// Saldo Credito

Local aEntidIni		:= {}
Local aEntidFim		:= {}

#IFDEF TOP
	Local aStruTmp		:= {}
	Local lTemQry		:= .F.
	Local nTrb			:= 0	                              
#ENDIF

Local nDigitos		:= 0
Local nMeter		:= 0
Local nPosG			:= 0
Local nDigitosG		:= 0 
Local aAreaAnt		:= Nil  

Local _lCtbIsCube	:= FindFunction( "CtbIsCube" ) .And. CtbIsCube()
Local aTmpFil		:= {}

//Variaveis para atualizar a regua desde as rotinas de geracao do arquivo temporario
Private oMeter1 		:= oMeter
Private oText1 		:= oText

DEFAULT lConsSaldo   := .F.
DEFAULT lPlGerSint   := .F.
DEFAULT cSegmentoG 	:= ""
DEFAULT lUsGaap		:=.F.
DEFAULT cMoedConv	:= ""
DEFAULT	cConsCrit	:= ""
DEFAULT dDataConv	:= CTOD("  /  /  ")
DEFAULT nTaxaConv	:= 0
DEFAULT lImpSint	:= .T.                                              
DEFAULT lImpMov		:= .T.
DEFAULT cSegmento	:= ""
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")
DEFAULT lImp3Ent	:= .F.
DEFAULT lImp4Ent	:= .F.
DEFAULT lImpEntGer	:= .F.
DEFAULT lImpConta	:= .T.
DEFAULT lFiltraCC	:= .F.
DEFAULT lFiltraIt	:= .F.
DEFAULT lFiltraCV	:= .F.
DEFAULT cMoedaDsc	:= '01'
DEFAULT lMovPeriodo := .F.
DEFAULT aSelFil 	:= {}
DEFAULT dDtCorte 	:= CTOD("  /  /  ")
DEFAULT lCompEnt	:= .F.
DEFAULT cArqAux		:= "cArqTmp"
DEFAULT cArqTmp 	:= Nil
DEFAULT lUsaNmVis	:= .F. 
DEFAULT lCttSint	:= .F.
DEFAULT cQuadroCTB:= ""
DEFAULT lTodasFil   := .F.
DEFAULT aEntidades  := {}
DEFAULT cCodEntidade:= ""
DEFAULT lDemDRE:=.F.
DEFAULT dFinalA 	:= CTOD("  /  /  ")
 
If FunName() == "CTBR561" .Or. FunName() == "CTBR502"  
	nTamCta := 100
Endif

__aTmpTCFil	:=	{}

If lRecDesp0 .And. ( Empty(cRecDesp) .Or. Empty(dDtZeraRD) )
	lRecDesp0 := .F.
EndIf

If FindFunction( "IsCtbJob" ) .And. IsCtbJob()
	DbSelectArea("CVO")
	CTBJobsStart()
	CheckCVO()
Endif

cIdent		:=	Iif(cIdent == Nil,'',cIdent)
nGrupo		:=	Iif(nGrupo == Nil,2,nGrupo)                                                 
cHeader		:= Iif(cHeader == Nil,'',cHeader)
cFiltroEnt	:= Iif(cFiltroEnt == Nil,"",cFiltroEnt)
cCodFilEnt	:= Iif(cCodFilEnt == Nil,"",cCodFilEnt)
Private nMin			:= 0
Private nMax			:= 0 

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]
dMinData := CTOD("")

If ExistBlock("ESPGERPLAN")
	ExecBlock("ESPGERPLAN",.F.,.F.,{oMeter,oText,oDlg,lEnd,cArqtmp,dDataIni,dDataFim,cAlias,cIdent,cContaIni,cContaFim,;
									cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,;
									cSegFim,cFiltSegm,lNImpMov,lImpConta,nGrupo,cHeader,lImpAntLP,dDataLP,nDivide,lVlrZerado,;
									cFiltroEnt,cCodFilEnt,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,lUsGaap,cMoedConv,;
									cConsCrit,dDataConv,nTaxaConv,aGeren,lImpMov,lImpSint,cFilUSU,lRecDesp0,;
									cRecDesp,dDtZeraRD,lImp3Ent,lImp4Ent,lImpEntGer,lFiltraCC,lFiltraIt,lFiltraCV,aSelFil,dDtCorte,cQuadroCTB })

	Return(cArqTmp)
EndIf

If cAlias == 'CTY'	//Se for Balancete de 2 Entidades filtrando pela 3a Entidade.
	aCampos := {{ "ENTID1"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
				 { "ENTRES1"	, "C", aTamCtaRes[1],0 },;  			// Codigo Reduzido da Conta
				 { "DESCENT1"	, "C", nTamCta		, 0 },;  			// Descricao da Conta
	 			 { "TIPOENT1"  	, "C", 01			, 0 },;				// Centro de Custo Analitico / Sintetico				 
 				 { "ENTSUP1"	, "C", aTamCC[1]	, 0 },;				// Codigo do Centro de Custo Superior
	   	         { "ENTID2"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
				 { "ENTRES2"	, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
				 { "DESCENT2"	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
				 { "TIPOENT2"	, "C", 01			, 0 },;				// Item Analitica / Sintetica			 
				 { "ENTSUP2"	, "C", aTamItem[1]	, 0 },; 			// Codigo do Item Superior
		 		 { "NORMAL"		, "C", 01			, 0 },;				// Situacao
				 { "SALDOANT"	, "N", aTamVal[1]+2, nDecimais},; 		// Saldo Anterior
	 		 	 { "SALDOANTDB"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Debito
			 	 { "SALDOANTCR"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Credito
			 	 { "SALDODEB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Debito
				 { "SALDOCRD"	, "N", aTamVal[1]+2	, nDecimais },;  	// Credito
				 { "SALDOATU"	, "N", aTamVal[1]+2, nDecimais },;  	// Saldo Atual               
				 { "SALDOATUDB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Debito
			     { "SALDOATUCR"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Credito
				 { "MOVIMENTO"	, "N", aTamVal[1]+2	, nDecimais },;  	// Movimento do Periodo
				 { "ORDEM"		, "C", 10			, 0 },;				// Ordem
				 { "GRUPO"		, "C", nTamGrupo	, 0 },;				// Grupo Contabil
		    	 { "IDENTIFI"	, "C", 01			, 0 },;			 
			     { "TOTVIS"		, "C", 01			, 0 },;			 
			     { "SLDENT"		, "C", 01			, 0 },;			 
			     { "FATSLD"		, "C", 01			, 0 },;			 
			     { "VISENT"		, "C", 01			, 0 },;			 
			  	 { "NIVEL1"		, "L", 01			, 0 }}				// Logico para identificar se eh de nivel 1 -> usado como totalizador do relatorio

ElseIf cAlias == 'CVY'	//Se for Balancete por cubo contabil

	aCampos := { { "ECX"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
				 { "ECXSUP"		, "C", aTamConta[1], 0 },;				// Conta Superior
		 		 { "ECXNORMAL"	, "C", 01			, 0 },;				// Situacao
				 { "ECXRES"		, "C", aTamCtaRes[1], 0 },;  			// Codigo Reduzido da Conta
				 { "ECXDESC"	, "C", nTamCta		, 0 },;  			// Descricao da Conta
				 { "ECY"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
				 { "ECYSUP"		, "C", aTamConta[1], 0 },;				// Conta Superior
		 		 { "ECYNORMAL"	, "C", 01			, 0 },;				// Situacao
				 { "ECYRES"		, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
				 { "ECYDESC" 	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
				 { "SALDOANT"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior
	   		 	 { "SALDOANTDB"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Debito
 				 { "SALDOANTCR"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Credito
				 { "SALDODEB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Debito
				 { "SALDOCRD"	, "N", aTamVal[1]+2	, nDecimais },;  	// Credito
				 { "SALDOATU"	, "N", aTamVal[1]+1	, nDecimais },;  	// Saldo Atual               
				 { "SALDOATUDB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Debito
				 { "SALDOATUCR"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Credito
				 { "MOVIMENTO"	, "N", aTamVal[1]+2	, nDecimais },;  	// Movimento do Periodo
				 { "TIPOECX"	, "C", 01			, 0 },;				// Conta Analitica / Sintetica           
 				 { "TIPOECY"  	, "C", 01			, 0 },;				// Centro de Custo Analitico / Sintetico
				 { "ORDEM"		, "C", 10			, 0 },;				// Ordem
				 { "GRUPO"		, "C", nTamGrupo	, 0 },;				// Grupo Contabil
			     { "IDENTIFI"	, "C", 01			, 0 },;			 
			     { "TOTVIS"		, "C", 01			, 0 },;			 
			     { "SLDENT"		, "C", 01			, 0 },;			 
			     { "FATSLD"		, "C", 01			, 0 },;			 
			     { "VISENT"		, "C", 01			, 0 },;			 
   			     { "ESTOUR" 	, "C", 01			, 0 },;			 	//Define se a conta esta estourada ou nao
				 { "NIVEL1"		, "L", 01			, 0 },; 
			 	 { "NATCTA"     , "C", 02           , 0 }}             //NATCTA -campo de natureza da conta para relatorio CTBR047					 

																		// totalizador do relatorio
Else
	aCampos := { { "CONTA"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
				 { "SUPERIOR"	, "C", aTamConta[1], 0 },;				// Conta Superior
		 		 { "NORMAL"		, "C", 01			, 0 },;				// Situacao
				 { "CTARES"		, "C", aTamCtaRes[1], 0 },;  			// Codigo Reduzido da Conta
				 { "DESCCTA"	, "C", nTamCta		, 0 },;  			// Descricao da Conta        
				 { "CUSTO"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
				 { "CCRES"		, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
				 { "DESCCC" 	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
		         { "ITEM"		, "C", aTamItem[1]	, 0 },; 	 		// Codigo do Item          
				 { "ITEMRES" 	, "C", aTamItRes[1], 0 },;  			// Codigo Reduzido do Item
				 { "DESCITEM" 	, "C", nTamItem		, 0 },;  			// Descricao do Item
	             { "CLVL"		, "C", aTamClVl[1]	, 0 },; 	 		// Codigo da Classe de Valor
    	         { "CLVLRES"	, "C", aTamCVRes[1], 0 },; 		 	// Cod. Red. Classe de Valor
				 { "DESCCLVL"   , "C", nTamClVl		, 0 },;  			// Descricao da Classe de Valor
				 { "SALDOANT"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior
	   		 	 { "SALDOANTDB"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Debito
 				 { "SALDOANTCR"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Credito
				 { "SALDODEB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Debito
				 { "SALDOCRD"	, "N", aTamVal[1]+2	, nDecimais },;  	// Credito
				 { "SALDOATU"	, "N", aTamVal[1]+1	, nDecimais },;  	// Saldo Atual               
				 { "SALDOATUDB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Debito
				 { "SALDOATUCR"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Credito
				 { "MOVIMENTO"	, "N", aTamVal[1]+2	, nDecimais },;  	// Movimento do Periodo
				 { "TIPOCONTA"	, "C", 01			, 0 },;				// Conta Analitica / Sintetica           
 				 { "TIPOCC"  	, "C", 01			, 0 },;				// Centro de Custo Analitico / Sintetico
	 			 { "TIPOITEM"	, "C", 01			, 0 },;				// Item Analitica / Sintetica			 
 				 { "TIPOCLVL"	, "C", 01			, 0 },;				// Classe de Valor Analitica / Sintetica			 
	 			 { "CCSUP"		, "C", aTamCC[1]	, 0 },;				// Codigo do Centro de Custo Superior
 				 { "CCNORMAL"  	, "C", 01			, 0 },;				// Situacao
				 { "ITSUP"		, "C", aTamItem[1]	, 0 },;				// Codigo do Item Superior
 				 { "ITNORMAL"  	, "C", 01			, 0 },;				// Situacao
	 			 { "CLSUP"	    , "C", aTamClVl[1] , 0 },;				// Codigo da Classe de Valor Superior
 				 { "CLNORMAL"  	, "C", 01			, 0 },;				// Situacao
				 { "ORDEM"		, "C", 10			, 0 },;				// Ordem
				 { "GRUPO"		, "C", nTamGrupo	, 0 },;				// Grupo Contabil
			     { "IDENTIFI"	, "C", 01			, 0 },;			 
			     { "TOTVIS"		, "C", 01			, 0 },;			 
			     { "SLDENT"		, "C", 01			, 0 },;			 
			     { "FATSLD"		, "C", 01			, 0 },;			 
			     { "VISENT"		, "C", 01			, 0 },;			 
   			     { "ESTOUR" 	, "C", 01			, 0 },;			 	//Define se a conta esta estourada ou nao
				 { "NIVEL1"		, "L", 01			, 0 },; 
			 	 { "NATCTA"     , "C", 02           , 0 }}             //NATCTA -campo de natureza da conta para relatorio CTBR047					 
					                                                 	// Logico para identificar se 
																		// eh de nivel 1 -> usado como
	   		                                                           // totalizador do relatorio]
	   		                                                           
	If _lCtbIsCube	 
		aAreaAnt := GetArea() 
			DbSelectArea('CT0')
			DbSetOrder(1)
			If DbSeek( xFilial('CT0') + '05' )
				While CT0->(!Eof()) .And. CT0->CT0_FILIAL == xFilial('CT0') 
			   		                                                         
			      	AADD( aCampos,{ "CODENT"+CT0->CT0_ID	, "C", TamSx3(CT0->CT0_CPOCHV)[1]	, 0 } )
			      	AADD( aCampos,{ "DESCENT"+CT0->CT0_ID  	, "C", TamSx3(CT0->CT0_CPODSC)[1]	, 0 } )
			      	AADD( aCampos,{ "TIPOENT"+CT0->CT0_ID  	, "C", 01	, 0 } )    
			      	
					CT0->(DbSkip())			   		 	                                                        
				EndDo			   		                                                           
	   		EndIf                                                           
		RestArea(aAreaAnt)	   		      
	EndIf	   		                                                           

	// Usado no mutacoes de patrimonio liquido inclui campo que alem da descricao da entidade
	// Que esta no DESCCTA tem tambem a descricao da conta inicial CTS_CT1INI
	If 	Type("lTRegCts") # "U" .And. ValType(lTRegCts) = "L" .And. lTRegCts
		Aadd(aCampos, { "DESCORIG"	, "C", nTamCta		, 0 } )	// Descricao da Origem do Valor
	Endif
	Aadd( aCampos, { "DESCCONT", "C", 200, 0 } ) //Descrição da origem do valor	
EndIf

Aadd(aCampos, { "FILIAL"	, "C", nTamFilial, 0 } )	// Cria Filial do Sistema

If CTS->(FieldPos("CTS_COLUNA")) > 0
	Aadd(aCampos, { "COLUNA"   	, "N", 01			, 0 })
EndIf

If 	Type("dSemestre") # "U" .And. ValType(dSemestre) = "D"
	Aadd(aCampos, { "SALDOSEM"	, "N", 17		, nDecimais }) 	// Saldo semestre
Endif

If Type("dPeriodo0") # "U" .And. ValType(dPeriodo0) = "D"
	Aadd(aCampos, { "SALDOPER"	, "N", 17		, nDecimais }) 	// Saldo Periodo determinado
	Aadd(aCampos, { "MOVIMPER"	, "N", 17		, nDecimais }) 	// Saldo Periodo determinado
Endif

If Type("lComNivel") # "U" .And. ValType(lComNivel) = "L"
	Aadd(aCampos, { "NIVEL"   	, "N", 02			, 0 })		// Nivel hieraquirco - Quanto maior mais analitico
Endif	

If ( cAlias = "CT7" .And. SuperGetMv("MV_CTASUP") = "S" ) .Or. ;
	( cAlias = "CT3" .And. SuperGetMv("MV_CTASUP") = "S" ) .Or. ;
	(cAlias == "CTU" .And. cIdent == "CTT" .And. GetNewPar("MV_CCSUP","")  == "S")  .Or. ;
	(cAlias == "CTU" .And. cIdent == "CTD" .And. GetNewPar("MV_ITSUP","") == "S") .Or. ;
	(cAlias == "CTU" .And. cIdent == "CTH" .And. GetNewPar("MV_CLSUP","") == "S") 
	Aadd(aCampos, { "ORDEMPRN" 	, "N", 06			, 0 })		// Ordem para impressao
Endif

If lMovPeriodo
	Aadd(aCampos, { "MOVPERANT"		, "N" , 17			, nDecimais }) 	// Saldo Periodo Anterior
EndIf
     
///// TRATAMENTO PARA ATUALIZAÇÃO DE SALDO BASE
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
	dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

//// TRATAMENTO PARA ATUALIZAÇÃO DE SALDOS COMPOSTOS ANTES DE EXECUTAR A QUERY DE FILTRAGEM
Do Case
Case cAlias == 'CTU'
	//Verificar se tem algum saldo a ser atualizado por entidade
	If cIdent == "CTT"
		cOrigem := 	'CT3'
	ElseIf cIdent == "CTD"
		cOrigem := 	'CT4'
	ElseIf cIdent == "CTH"
		cOrigem := 	'CTI'		
	Else
		cOrigem := 	'CTI'		
	Endif
Case cAlias == 'CTV'
	cOrigem := "CT4"
	//Verificar se tem algum saldo a ser atualizado
Case cAlias == 'CTW'			
	cOrigem		:= 'CTI'	/// HEADER POR CLASSE DE VALORES
	//Verificar se tem algum saldo a ser atualizado
Case cAlias == 'CTX'			
	cOrigem		:= 'CTI'		
EndCase	
              
IF cAlias$("CTU/CTV/CTW/CTX")                                                                                                        

	Ct360Data(cOrigem,cAlias,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,dDataFim,,,,,,,cFilAnt,,aSelFil,lTodasFil)

	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil,aTmpFil)},"","",.F.)
		oProcess:Activate()	
	Else		//Se nao atualiza os saldos compostos, somente da mensagem
		If !Empty(dMinData) .and. ( dDataIni >= dMinData .OR. dMinData <= dDataFim )
			cMensagem	:= STR0016
			cMensagem	+= STR0017		
			MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
			Return							//atraves da rotina de saldos compostos	
		EndIf    
	EndIf	
Endif

Do Case
 /************************************
   Consulta saldo pelo cubo contabil 
//************************************/
Case cAlias  == "CVY"
	cEntidIni	:= cContaIni
	cEntidFim	:= cContaFim
	cCodMasc		:= aSetOfBook[2]
	cChave := "ECX+ECY"

	#IFDEF TOP   
		If TcSrvType() != "AS/400"                     			
			//Se nao tiver plano gerencial. 
			If Empty(aSetOfBook[5])
				/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
				If cFilUsu == ".T."
					cFilUsu := ""
				EndIf
				CtbRunCube(dDataIni,dDataFim,cAlias,cEntidIni,cEntidFim,cCCIni,cCCFim,cMoeda,;
							cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUsu,cMoedaDsc,aSelFil,dDtCorte,lTodasFil,aTmpFil)
							
				If Empty(cFilUSU)
					cFILUSU := ".T."
				Endif						
				lTemQuery := .T.
			Endif
		EndIf
	#ENDIF

Case cAlias  == "CT7"            
	cEntidIni	:= cContaIni
	cEntidFim	:= cContaFim
	cCodMasc		:= aSetOfBook[2]
	If nGrupo == 2
		cChave := "CONTA"
	Else									// Indice por Grupo -> Totaliza por grupo
		cChave := "CONTA+GRUPO"
	EndIf

	#IFDEF TOP   
		If TcSrvType() != "AS/400"                     			
			//Se nao tiver plano gerencial. 
			If Empty(aSetOfBook[5])
				/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
				If cFilUsu == ".T."
					cFilUsu := ""
				EndIf
				CT7BlnQry(dDataIni,dDataFim,cAlias,cEntidIni,cEntidFim,cMoeda,;
							cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUsu,cMoedaDsc,aSelFil,dDtCorte,lTodasFil,aTmpFil)
				If Empty(cFilUSU)
					cFILUSU := ".T."
				Endif						
				lTemQuery := .T.
			Endif
		EndIf
	#ENDIF

Case cAlias == 'CT3'    
	cEntidIni	:= cCCIni
	cEntidFim	:= cCCFim

	If lImpConta	
		If cHeader == "CT1"
			cChave		:= "CONTA+CUSTO"
			cCodMasc	:= aSetOfBook[2]				
		Else
			If nGrupo == 2
				cChave   := "CUSTO+CONTA"                      
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "CUSTO+CONTA+GRUPO"
			EndIf	
			cCodMasc	:= aSetOfBook[2]					
			cMascaraG	:= aSetOfBook[6]			
		Endif
	Else		//Balancete de Centro de Custo (filtrando por conta) 
		cChave	:= "CUSTO"
		cCodMasc:= aSetOfBook[6]
	EndIf

	#IFDEF TOP
		If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])
			If cFilUsu == ".T."
				cFilUsu := ""
			EndIf
			If lImpConta
				IF !lCompEnt
					/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
					CT3BlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)						
				Else
					/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
					CT3BlnQryC(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,,aTmpFil)
				Endif
			Else
				Ct3Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
					cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
							lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)	
			EndIf						
			lTemQuery := .T.
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif												
		EndIf
	#ENDIF		

Case cAlias =='CT4' 
	If lImp3Ent	//Balancete CC / Conta / Item
		If cHeader == "CTT"
			#IFDEF TOP
				If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])
					If cFilUsu == ".T."
						cFilUsu := ""
					EndIf
					/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
					CT4Bln3Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)
					lTemQuery := .T.
					If Empty(cFilUSU)
						cFILUSU := ".T."
					Endif	
				EndIf
			#ENDIF		
			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cChave		:= "CUSTO+CONTA+ITEM"
			cCodMasc	:= aSetOfBook[2]
		EndIf	
	Else
		cEntidIni	:= cItemIni
		cEntidFim	:= cItemFim
		If lImpConta
			If cHeader == "CT1"	//Se for for Balancete Conta x Item
				cChave	:= "CONTA+ITEM"
				cCodMasc		:= aSetOfBook[4]			
			Else
				cChave   := "ITEM+CONTA"	
				cCodMasc		:= aSetOfBook[2]					
			EndIf	
		Else	//Balancete de Item filtrando por conta
			cChave		:= "ITEM"
			cCodMasc	:= aSetOfBook[7]
		EndIf
		#IFDEF TOP
			If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])
			If cFilUsu == ".T."
				cFilUsu := ""
			EndIf
			If lImpConta
				/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
				CT4BlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cItemIni,cItemFim,cMoeda,;
							cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)
			Else
				Ct4Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
							cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
							lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)	
			EndIf
			lTemQuery := .T.
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif												
			EndIf
		#ENDIF	
	EndIf
Case cAlias == 'CTI'     
	If lImp4Ent	//Balancete CC x Cta x Item x Cl.Valor
		If cHeader == "CTT"             
			#IFDEF TOP
				If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5]) .and. !lImpAntLP
					If cFilUsu == ".T."
						cFilUsu := ""
					EndIf
					/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
					CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil,aTmpFil)
					lTemQuery := .T.
					If Empty(cFilUSU)
						cFILUSU := ".T."
					Endif															
				EndIf
			#ENDIF				
			cChave		:= "CUSTO+CONTA+ITEM+CLVL"
			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cCodMasc	:= aSetOfBook[2]			
		EndIf	
	Else
		cEntidIni	:= cClVlIni
		cEntidFim	:= cClvlFim
	
		If lImpConta
			If cHeader == "CT1"
				cChave		:= "CONTA+CLVL"
				cCodMasc	:= aSetOfBook[2]				
			Else		
				cChave   := "CLVL+CONTA"
			EndIf     
			#IFDEF TOP
				If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])							
					If cFilUsu == ".T."
						cFilUsu := ""
					EndIf
					/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
					CTIBlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cClVlIni,cClVlFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)
					lTemQuery := .T.
					If Empty(cFilUSU)
						cFILUSU := ".T."
					Endif															
				EndIf
			#ENDIF							
		Else	//Balancete de Cl.Valor filtrando por conta
			cChave   := "CLVL"
			cCodMasc := aSetOfBook[8]	
			#IFDEF TOP
				If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])			
					If cFilUsu == ".T."
						cFilUsu := ""
					EndIf
					CtIBln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
								lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)	
					lTemQuery := .T.
					If Empty(cFilUSU)
						cFILUSU := ".T."
					Endif															
				EndIf
			#ENDIF							
		EndIf
	EndIf
Case cAlias == 'CTU'
	If cIdent == 'CTT'
		cEntidIni	:= cCCIni
		cEntidFim	:= cCCFim	
		cChave		:= "CUSTO"
		cCodMasc		:= aSetOfBook[6]		
	ElseIf cIdent == 'CTD'
		cEntidIni	:= cItemIni
		cEntidFim	:= cItemFim		
		cChave   := "ITEM"
		cCodMasc		:= aSetOfBook[7]		
	ElseIf cIdent == 'CTH'
		cEntidIni	:= cClVlIni
		cEntidFim	:= cClvlFim		
		cChave   := "CLVL"
		cCodMasc		:= aSetOfBook[8]		
	Endif
	#IFDEF TOP  
		If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])
			/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
			If cFilUsu == ".T."
				cFilUsu := ""
			EndIf
			CTUBlnQry(dDataIni,dDataFim,cAlias,cIdent,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,aSelFil,lTodasFil,aTmpFil)
			lTEmQuery := .T.
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif								
		EndIf
	#ENDIF	
Case cAlias == 'CTV'           
	If cHeader == 'CTT'
		cChave   := "CUSTO+ITEM"	
		cEntidIni1	:= cCCIni
		cEntidFim1	:= cCCFim
		cEntidIni2	:= cItemIni
		cEntidFim2	:= cItemFim
	ElseIf cHeader == 'CTD'
		cChave   := "ITEM+CUSTO"	
		cEntidIni1	:= cItemIni
		cEntidFim1	:= cItemFim	
		cEntidIni2	:= cCCIni
		cEntidFim2	:= cCCFim
	EndIf
Case cAlias == 'CTW'
	If cHeader	== 'CTT'
		cChave   := "CUSTO+CLVL"			
		cEntidIni1	:=	cCCIni
		cEntidFim1	:=	cCCFim 	            		
		cEntidIni2	:=	cClVlIni
		cEntidFim2	:=	cClVlFim		
	ElseIf cHeader == 'CTH'                
		cChave   := "CLVL+CUSTO"			
		cEntidIni1	:=	cClVlIni
		cEntidFim1	:=	cClVlFim
		cEntidIni2	:=	cCCIni
		cEntidFim2	:=	cCCFim 	
	EndIf	
Case cAlias == 'CTX'
	If cHeader == 'CTD'
		cChave  	 := "ITEM+CLVL"			
		cEntidIni1	:= 	cItemIni
		cEntidFim1	:= 	cItemFim
		cEntidIni2	:= 	cClVlIni
		cEntidFim2	:= 	cClVlFim		
	ElseIf cHeader == 'CTH'
		cChave  	 := "CLVL+ITEM"			
		cEntidIni1	:= 	cClVlIni
		cEntidFim1	:= 	cClVlFim			
		cEntidIni2	:= 	cItemIni 	
		cEntidFim2	:= 	cItemFim 	
	EndIf                                
Case cAlias	== 'CTY'
	cChave			:="ENTID1+ENTID2"
	If cHeader == 'CTT' .And. cFiltroEnt == 'CTD'	
		cEntidIni1	:= cCCIni
		cEntidFim1	:= cCCFim
		cEntidIni2	:= cClVlIni
		cEntidFim2	:= cClvlFim
	ElseIf cHeader == 'CTT' .And. cFiltroEnt == 'CTH'
		cEntidIni1	:= cCCIni
		cEntidFim1	:= cCCFim
		cEntidIni2	:= cItemIni
		cEntidFim2	:= cItemFim
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTT'
		cEntidIni1	:= cItemIni
		cEntidFim1	:= cItemFim	
		cEntidIni2	:= cClVlIni
		cEntidFim2	:= cClVlFim	
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTH'
		cEntidIni1	:= cItemIni
		cEntidFim1	:= cItemFim	
		cEntidIni2	:= cCCIni
		cEntidFim2	:= cCCFim		
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTT'
		cEntidIni1	:= cClVlIni
		cEntidFim1	:= cClVlFim	
		cEntidIni2	:= cItemIni
		cEntidFim2	:= cItemFim		
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTD'
		cEntidIni1	:= cClVlIni
		cEntidFim1	:= cClVlFim	
		cEntidIni2	:= cCCIni
		cEntidFim2	:= cCCFim					
	EndIf		
EndCase

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
	If cAlias $ "CT3/CT4/CTI"		//Se for Balancete Entidade/Entidade Gerencial
		Do Case
		Case cAlias == "CT3"
			cChave	:= "CUSTO+CONTA"			
		Case cAlias == "CT4"
			cChave	:= "ITEM+CONTA"						
		Case cAlias == "CTI"
			cChave	:= "CLVL+CONTA"						
		EndCase		
	ElseIf cAlias = 'CTU'
		Do Case
		Case cIdent = 'CTT'
			cChave	:= "CUSTO"		
		Case cIdent = 'CTD'
			cChave	:= "ITEM"		
		Case cIdent = 'CTH'
			cChave	:= "CLVL"		
		EndCase	
	ElseIf cAlias  == "CVY"
		cChave := "ECX+ECY"	
	Else 
		If _lCtbIsCube        
			If !Empty(cCodEntidade)
			   cChave	:= "CODENT"+cCodEntidade
			Else
			   cChave	:= "CONTA"			
			EndIf			   
		Else
		   cChave	:= "CONTA"		
		EndIF		   
	EndIf  
Endif


If Empty( aCampos )
	ConOut("Erro na criacao da tabela temporaria")
	Return .F.
EndIf

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."

	If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
		cArqTmp1 := CriaTrab(, .F.)
		IndRegua(cArqAux,cArqTmp1,"ORDEM",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
	Endif	
	
	dbSelectArea(cArqAux)
	DbClearIndex()
	dbSetIndex(cArqInd+OrdBagExt())
	
	If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
		dbSetIndex(cArqTmp1+OrdBagExt())
	Endif
Endif
#IFDEF TOP
	If FunName() <> "CTBR195" .or. (FunName() == "CTBR195" .and. !lImpAntLP)
		//// SE FOR DEFINIÇÃO TOP 
		If TcSrvType() != "AS/400" .and. lTemQuery .and. Select("TRBTMP") > 0 	/// E O ALIAS TRBTMP ESTIVER ABERTO (INDICANDO QUE A QUERY FOI EXECUTADA)							
			If !Empty(cSegmento)
				If Len(aSetOfBook) == 0 .or. Empty(aSetOfBook[1])
					Help("CTN_CODIGO")
					Return(cArqTmp)
				Endif
				dbSelectArea("CTM")
				dbSetOrder(1)
				If MsSeek(xFilial()+cCodMasc)
					While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
						nPos += Val(CTM->CTM_DIGITO)
						If CTM->CTM_SEGMEN == strzero(val(cSegmento),2)
							nPos -= Val(CTM->CTM_DIGITO)
							nPos ++
							nDigitos := Val(CTM->CTM_DIGITO)      
							Exit
						EndIf	
						dbSkip()
					EndDo	
				Else
					Help("CTM_CODIGO")
					Return(cArqTmp)
				EndIf	
			EndIf	
			
			If cAlias == "CT3" .And. cHeader == "CTT" .And. !Empty(cMascaraG)
				If !Empty(cSegmentoG)
					dbSelectArea("CTM")
					dbSetOrder(1)
					If MsSeek(xFilial()+cMascaraG)
						While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascaraG
							nPosG += Val(CTM->CTM_DIGITO)
							If CTM->CTM_SEGMEN == cSegmentoG
								nPosG -= Val(CTM->CTM_DIGITO)
								nPosG ++
								nDigitosG := Val(CTM->CTM_DIGITO)      
								Exit
							EndIf	
							dbSkip()
						EndDo	
					EndIf	
				EndIf		
			EndIf	
			
  			dbSelectArea("TRBTMP")
			aStruTMP := dbStruct()			/// OBTEM A ESTRUTURA DO TMP

			nCampoLP	 := Ascan(aStruTMP,{|x| x[1]=="SLDLPANTDB"})
			dbSelectArea("TRBTMP")
			If ValType(oMeter) == "O"				
				oMeter:SetTotal(TRBTMP->(RecCount()))
				oMeter:Set(0)
			EndIf

			dbGoTop()						/// POSICIONA NO 1º REGISTRO DO TMP
			While TRBTMP->(!Eof())			/// REPLICA OS DADOS DA QUERY (TRBTMP) PARA P/ O TEMPORARIO EM DISCO
		
				//Se nao considera apuracao de L/P sera verificado na propria query
				dbSelectArea("TRBTMP")								
				If !lVlrZerado .And. lImpAntLP
					If TRBTMP->((SALDOANTDB - SLDLPANTDB) - (SALDOANTCR - SLDLPANTCR)) == 0 .And. ;
						TRBTMP->(SALDODEB-MOVLPDEB) == 0 .And. TRBTMP->(SALDOCRD-MOVLPCRD) == 0					
						dbSkip()
						Loop  				
					EndIf				
				ElseIf !lVlrZerado
					If TRBTMP->(SALDOANTDB - SALDOANTCR) == 0 .And. TRBTMP->SALDODEB == 0 .And. TRBTMP->SALDOCRD == 0
						dbSkip()
						Loop				
					EndIf								
				EndIf					

				//Verificacao da  Data Final de Existencia da Entidade somente se imprime saldo zerado 
				// e se realemten nao tiver saldo e movimento para a entidade. Caso tenha algum movimento
				//ou saldo devera imprimir.  												
				If lVlrZerado 
					If lImpAntLP 					
						If ((SALDOANTDB - SLDLPANTDB) == 0 .And. (SALDOANTCR - SLDLPANTCR) == 0 .And. ;
							(SALDODEB-MOVLPDEB) == 0 .And. (SALDOCRD-MOVLPCRD) == 0)
							//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
							//relatorio for maior, nao ira imprimir a entidade. 
							If  cAlias $ "CT7/CT3/CT4/CTI" 
								If lCT1EXDTFIM .AND. type( 'TRBTMP->CT1DTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CT1DTEXSF) .And. (dDataIni > TRBTMP->CT1DTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
								EndIf
							Endif
							
							If cAlias == "CT3" .Or. ( cAlias == "CTU" .And. cIdent == "CTT")  .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTTEXDTFIM .and. type( 'TRBTMP->CTTDTEXSF' ) # 'U'
									If !Empty(TRBTMP->CTTDTEXSF) .And. (dDataIni > TRBTMP->CTTDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf                     
								Endif
							EndIf                               
					
							If cAlias == "CT4" .Or. ( cAlias == "CTU" .And. cIdent == "CTD") .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTDEXDTFIM .AND. type( 'TRBTMP->CTDDTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CTDDTEXSF) .And. (dDataIni > TRBTMP->CTDDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
			                    EndIf                           
			      			Endif

							If cAlias == "CTI"	.Or. ( cAlias == "CTU" .And. cIdent == "CTH")
								If lCTHEXDTFIM .AND. type( 'TRBTMP->CTHDTEXSF' ) # 'U'
									If !Empty(TRBTMP->CTHDTEXSF) .And. (dDataIni > TRBTMP->CTHDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									Endif
								EndIf
							EndIf 										
						EndIf
					Else                            
						If (SALDOANTDB  == 0 .And. SALDOANTCR  == 0 .And. SALDODEB == 0 .And. SALDOCRD == 0) 
							If cAlias $ "CT7/CT3/CT4/CTI" .AND. type( 'TRBTMP->CT1DTEXSF' ) # 'U'
				 				If lCT1EXDTFIM .AND. !Empty(TRBTMP->CT1DTEXSF) .And. (dDataIni > TRBTMP->CT1DTEXSF)  
									dbSelectArea("TRBTMP")
									dbSkip()
									Loop													
								EndIf																								
							EndIf                                                               																
							
							If cAlias == "CT3" .Or. ( cAlias == "CTU" .And. cIdent == "CTT") .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTTEXDTFIM .AND. type( 'TRBTMP->CTTDTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CTTDTEXSF) .And. (dDataIni > TRBTMP->CTTDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									Endif
								EndIf							
							EndIf														
						
							If cAlias == "CT4" .Or. ( cAlias == "CTU" .And. cIdent == "CTD")  .Or. ( cAlias == "CTI" .And. lImp4Ent)
					 			If lCTDEXDTFIM .AND. type( 'TRBTMP->CTDDTEXSF' ) # 'U'
					 				IF !Empty(TRBTMP->CTDDTEXSF) .And. (dDataIni > TRBTMP->CTDDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop
									EndIf   
								Endif
		                    EndIf                           
		
							If cAlias == "CTI"	.Or. ( cAlias == "CTU" .And. cIdent == "CTH")
					 			If lCTHEXDTFIM .AND. type( 'TRBTMP->CTHDTEXSF' ) # 'U' 
					 				IF !Empty(TRBTMP->CTHDTEXSF) .And. (dDataIni > TRBTMP->CTHDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
								Endif
							EndIf	                    								
						EndIf
					EndIf
				EndIf
			
				If cAlias == "CTU"              
					Do Case
					Case cIdent	== "CTT"
						cCodigo	:= TRBTMP->CUSTO
					Case cIdent	== "CTD"
						cCodigo	:= TRBTMP->ITEM
					Case cIdent	== "CTH"
						cCodigo	:= TRBTMP->CLVL					
					EndCase                   
				Else
					If lImpConta .Or. cAlias == "CT7"
						cCodigo	:= TRBTMP->CONTA
					Else
						If cAlias == "CT3"
							cCodigo	:= TRBTMP->CUSTO							
						ElseIf cAlias == "CT4"
							cCodigo	:= TRBTMP->ITEM							
						ElseIf cAlias == "CTI"
							cCodigo	:= TRBTMP->CLVL												
						EndIf
					EndIf
					If cAlias == "CT3" .And. cHeader == "CTT"
						cCodGer	:= TRBTMP->CUSTO						
					EndIf
				EndIf
			
				If !Empty(cSegmento)
					If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
						If  !(Substr(cCodigo,nPos,nDigitos) $ (cFiltSegm) ) 
							dbSkip()
							Loop
						EndIf	
					Else
						If Substr(cCodigo,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
							Substr(cCodigo,nPos,nDigitos) > Alltrim(cSegFim)
							dbSkip()
							Loop
						EndIf	
					Endif
				EndIf		

				//Caso faca filtragem por segmento gerencial,verifico se esta dentro 
				//da solicitacao feita pelo usuario. 
				If cAlias == "CT3" .And. cHeader == "CTT"
					If !Empty(cSegmentoG)
						If Empty(cSegIniG) .And. Empty(cSegFimG) .And. !Empty(cFiltSegmG)
							If  !(Substr(cCodGer,nPosG,nDigitosG) $ (cFiltSegmG) ) 
								dbSkip()
								Loop
							EndIf	
						Else
		 					If Substr(cCodGer,nPosG,nDigitosG) < Alltrim(cSegIniG) .Or. ;
								Substr(cCodGer,nPosG,nDigitosG) > Alltrim(cSegFimG)
								dbSkip()
								Loop
							EndIf	
						Endif
					EndIf						
				EndIf
									
				If &("TRBTMP->("+cFILUSU+")")				
					RecLock(cArqAux,.T.)   
					
					For nTRB := 1 to Len(aStruTMP)
						Field->&(aStruTMP[nTRB,1]) := TRBTMP->&(aStruTMP[nTRB,1])			
						If Subs(aStruTmp[nTRB][1],1,6) $ "SALDODEB/SALDOCRD/SALDOANTDB/SALDOANTCR/SLDLPANTCR/SLDLPANTDB/MOVLPDEB/MOVLPCRD" .And. nDivide > 0 
							Field->&(aStruTMP[nTRB,1])	:=((TRBTMP->&(aStruTMP[nTRB,1])))/ndivide                   
						EndIf										
					Next                    
					(cArqAux)->FILIAL	:= cFilAnt 
			
					If cAlias	== "CTU"            
						Do Case
						Case cIdent	== "CTT"
						    If Empty(TRBTMP->DESCCC)
								(cArqAux)->DESCCC		:= TRBTMP->DESCCC01
						    EndIf						    
						Case cIdent == "CTD"
							If Empty(TRBTMP->DESCITEM)
								(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01							
							EndIf						
						Case cIdent == "CTH"
							If Empty(TRBTMP->DESCCLVL)							
								(cArqAux)->DESCCLVL	:= TRBTMP->DESCCV01							
							EndIf						
						EndCase					
					Else
						If lImpConta .or. cAlias == "CT7"
							If Empty(TRBTMP->DESCCTA) .AND. TRBTMP->(FieldPos( "DESCCTA01" )) > 0 .AND. !Empty(TRBTMP->DESCCTA01)
								(cArqAux)->DESCCTA	:= TRBTMP->DESCCTA01
							EndIf
						EndIf
			             
						If cAlias == "CT4"            
							If !lImp3Ent 
								If cMoeda <> '01' .And. Empty(TRBTMP->DESCITEM)
									(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01
								EndIf    
							EndIf    
								
							If lImp3Ent	//Balancete CC / Conta / Item								             
								If Empty(TRBTMP->DESCCC)
									(cArqAux)->DESCCC	:= TRBTMP->DESCCC01
								EndIf        								
								
								If TRBTMP->ALIAS == 'CT4'
									If Empty(TRBTMP->DESCITEM)
										(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01																			
								    EndIf
								EndIf
							EndIf
						EndIf
						
						If cAlias == "CTI" .And. lImp4Ent
							If !Empty(CLVL)
								If Empty(TRBTMP->DESCCLVL)							
									(cArqAux)->DESCCLVL	:= TRBTMP->DESCCV01							
								EndIf						
							EndiF
							
						    If !Empty(ITEM)
								If Empty(TRBTMP->DESCITEM)
									(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01
								EndIf
							Endif
							                           
							If !Empty(CUSTO)
							    If Empty(TRBTMP->DESCCC)
									(cArqAux)->DESCCC		:= TRBTMP->DESCCC01													    
							    EndIf						    
							EndIf					
						EndIf
					EndIf
					
							//Se for Relatorio US Gaap
					If lUsGaap
					
						nSlAntGap	:= TRBTMP->(SALDOANTDB - SALDOANTCR)	// Saldo Anterior
						nSlAntGapD	:= TRBTMP->(SALDOANTDB)					// Saldo anterior debito
						nSlAntGapC	:= TRBTMP->(SALDOANTCR)					// Saldo anterior credito	
						nSlAtuGap	:= TRBTMP->((SALDOANTDB+SALDODEB)- (SALDOANTCR+SALDOCRD))	// Saldo Atual           
						nSlAtuGapD	:= TRBTMP->(SALDOANTDB+SALDODEB)					// Saldo Atual debito
						nSlAtuGapC	:= TRBTMP->(SALDOANTCR+SALDOCRD)					// Saldo Atual credito
						
			            nSlDebGap	:= TRBTMP->((SALDOANTDB+SALDODEB) - SALDOANTDB)		// Saldo Debito
			            nSlCrdGap	:= TRBTMP->((SALDOANTCR+SALDOCRD) - SALDOANTCR)		// Saldo Credito
					
						If cConsCrit == "5"	//Se for Criterio do Plano de Contas
							cCritPlCta	:= Ctr045Med(cMoedConv)
						EndIf
			
						If cConsCrit $ "123" .Or. (cConsCrit == "5" .And. cCritPlCta $ "123")
							If cConsCrit == "5"					
								(cArqAux)->SALDOANT	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGap)					
								(cArqAux)->SALDOANTDB	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapD)										
								(cArqAux)->SALDOANTCR	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapC)					
								(cArqAux)->SALDOATU	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAtuGap)					
								(cArqAux)->SALDOATUDB	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAtuGapD)					
								(cArqAux)->SALDOATUCR	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapC)									
								(cArqAux)->SALDODEB	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlDebGap)									
								(cArqAux)->SALDOCRD	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlCrdGap)														
							Else
								(cArqAux)->SALDOANT	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGap)					
								(cArqAux)->SALDOANTDB	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapD)										
								(cArqAux)->SALDOANTCR	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapC)					
								(cArqAux)->SALDOATU	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAtuGap)					
								(cArqAux)->SALDOATUDB	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAtuGapD)					
								(cArqAux)->SALDOATUCR	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapC)									
								(cArqAux)->SALDODEB	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlDebGap)									
								(cArqAux)->SALDOCRD	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlCrdGap)													
							EndIf        
						ElseIf cConsCrit == "4" .Or. (cConsCrit == "5" .And. cCritPlCta == "4")	
							(cArqAux)->SALDOANT	:= nSlAntGap/nTaxaConv
							(cArqAux)->SALDOANTDB	:= nSlAntGapD/nTaxaConv 
							(cArqAux)->SALDOANTCR	:= nSlAntGapC/nTaxaConv 
							(cArqAux)->SALDOATU	:= nSlAtuGap/nTaxaConv 
							(cArqAux)->SALDOATUDB	:= nSlAtuGapD/nTaxaConv 
							(cArqAux)->SALDOATUCR	:= nSlAtuGapC/nTaxaConv  
							(cArqAux)->SALDODEB	:= nSlDebGap/nTaxaConv
							(cArqAux)->SALDOCRD	:= nSlCrdGap/nTaxaConv			
						EndIf			
					EndIf		        		
				
					If Empty( dDtCorte )
						If nCampoLP > 0 
							(cArqAux)->SALDOANTDB	:= SALDOANTDB - SLDLPANTDB
							(cArqAux)->SALDOANTCR	:= SALDOANTCR - SLDLPANTCR
							(cArqAux)->SALDODEB	:= SALDODEB - MOVLPDEB
							(cArqAux)->SALDOCRD	:= SALDOCRD - MOVLPCRD
						EndIf					
				 		
				 		(cArqAux)->SALDOANT	:= SALDOANTCR - SALDOANTDB
						(cArqAux)->SALDOATUDB	:= SALDOANTDB + SALDODEB
						(cArqAux)->SALDOATUCR	:= SALDOANTCR + SALDOCRD 				 	
						(cArqAux)->SALDOATU	:= SALDOATUCR - SALDOATUDB			
						(cArqAux)->MOVIMENTO	:= SALDOCRD   - SALDODEB			
					Else 
						nSaldoCrt := 0

						If lImpAntLP .And. nCampoLP > 0  
							IF Type( "(cArqAux)->SLLPATCTDB" ) # "U" .AND.Type( "(cArqAux)->SLLPATCTCR" ) # "U" 
								nSaldoCrt := ((cArqAux)->SLLPATCTDB - (cArqAux)->SLLPATCTCR)
							Endif

							(cArqAux)->SALDOANTDB	:= (SALDOANTDB - SLDLPANTDB ) + iif( nSaldoCrt > 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDOANTCR	:= (SALDOANTCR - SLDLPANTCR ) + iif( nSaldoCrt < 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDODEB	:= SALDODEB - MOVLPDEB
							(cArqAux)->SALDOCRD	:= SALDOCRD - MOVLPCRD
						Else
							IF Type( "(cArqAux)->SLDANTCTDB" ) # "U" .AND.Type( "(cArqAux)->SLDANTCTCR" ) # "U" 
								nSaldoCrt := ((cArqAux)->SLDANTCTDB - (cArqAux)->SLDANTCTCR)
							Endif

							(cArqAux)->SALDOANTDB	:= SALDOANTDB + iif( nSaldoCrt > 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDOANTCR	:= SALDOANTCR + iif( nSaldoCrt < 0 , Abs( nSaldoCrt ) , 0 ) 
						EndIf					
				 		
				 		(cArqAux)->SALDOANT	:= SALDOANTCR - SALDOANTDB
						(cArqAux)->SALDOATUDB	:= SALDOANTDB + SALDODEB
						(cArqAux)->SALDOATUCR	:= SALDOANTCR + SALDOCRD 				 	
						(cArqAux)->SALDOATU	:= SALDOATUCR - SALDOATUDB			
						(cArqAux)->MOVIMENTO	:= SALDOCRD   - SALDODEB			    
					
					Endif
					
					
				    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
					If ( lImpConta .Or. cAlias == "CT7") .And. lRecDesp0 .And. Subs(TRBTMP->CONTA,1,1) $ cRecDesp		
					
						If cAlias == "CT7" .Or. ( cAlias == "CT3" .And. cHeader == "CT1" )
							aSldRecDes	:= SaldoCT7Fil(TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.,nil,aSelFil,nil,lTodasFil)		
						ElseIf cAlias == "CT3" .And. cHeader == "CTT"
							aSldRecDes	:= SaldoCT3Fil(TRBTMP->CONTA,TRBTMP->CUSTO,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.,Nil,aSelFil,lTodasFil)									
						ElseIf cAlias == "CT4" .And. cHeader == "CTD"
							cCusIni		:= ""
							cCusFim		:= Repl("Z",aTamCC[1])
							aSldRecDes	:= SaldTotCT4(TRBTMP->ITEM,TRBTMP->ITEM,cCusIni,cCusFim,TRBTMP->CONTA,TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,aSelFil,,,,,,,,lTodasFil)
						Elseif cAlias == "CTI" .And. cHeader == "CTH"
							cCusIni		:= ""
							cCusFim		:= Repl("Z",aTamCC[1])
							
							cItIni  	:= ""
							cItFim   	:= Repl("z",aTamItem[1])
					
							aSldRecDes := SaldTotCTI(TRBTMP->CLVL,TRBTMP->CLVL,cItIni,cItFim,cCusIni,cCusFim,;
							TRBTMP->CONTA,TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,aSelFil,,,,,,,,lTodasFil)
						EndIf                        

						If nDivide > 1
							For nCont := 1 To Len(aSldRecDes)
								aSldRecDes[nCont] := Round(NoRound((aSldRecDes[nCont]/nDivide),3),2)
							Next nCont		
						EndIf								

						nSldRDAtuD	:=	aSldRecDes[4] 
						nSldRDAtuC	:=	aSldRecDes[5]
						nSldAtuRD	:= nSldRDAtuC - nSldRDAtuD			
                                                
						(cArqAux)->SALDOANT		-= nSldAtuRD
						(cArqAux)->SALDOANTDB	-= nSldRDAtuD
						(cArqAux)->SALDOANTCR	-= nSldRDAtuC 	
						(cArqAux)->SALDOATU		-= nSldAtuRD
						(cArqAux)->SALDOATUDB	-= nSldRDAtuD
						(cArqAux)->SALDOATUCR	-= nSldRdAtuC			
					EndIf                        

					IF (cArqAux)->( FieldPos( "NATCTA" ) ) > 0
						(cArqAux)->NATCTA := NATCTA   // Faz retorno do campo CT1_NATCTA
					Endif

					(cArqAux)->(MsUnlock())
				EndIf					
				TRBTMP->(dbSkip())     
				nMeter++
				if nMeter%1000 = 0           // AQUI
					If ValType(oMeter) == "O"
				    	oMeter:Set(nMeter)				
				  	EndIf
			  	Endif
			Enddo

			dbSelectArea("TRBTMP")
			dbCloseArea()					/// FECHA O TRBTMP (RETORNADO DA QUERY)
			lTemQry := .T.
		Endif
	EndIf
#ENDIF


dbSelectArea(cArqAux)
dbSetOrder(1)

If cAlias $ 'CT3/CT4/CTI' //Se imprime CONTA+ ENTIDADE
	If !Empty(aSetOfBook[5])
		If !lImpConta	//Se for balancete de 1 entidade filtrada por conta
			If cAlias == "CT3"
				cIdent	:= "CTT"
			ElseIf cAlias == "CT4"
				cIdent	:= "CTD"			
			ElseIf cAlias == "CTI"
				cIdent 	:= "CTH"
			EndIf
			// Monta Arquivo Lendo Plano Gerencial                                   
			// Neste caso a filtragem de entidades contabeis é desprezada!
			CtbPlGeren(	oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,"CTU",;
						cIdent,lImpAntLP,dDataLP,lVlrZerado,cEntidIni,cEntidFim,aGeren,lImpSint,lRecDesp0,cRecDesp,dDtZeraRD,,cSaldos,lPlGerSint,lConsSaldo,,lUsaNmVis,@cNomeVis)
			dbSetOrder(2)
		Else	
			If lImpEntGer	//Se for balancete de Entidade (C.Custo/Item/Cl.Vlr por Entid. Gerencial)
			 	CtPlEntGer(	oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,cAlias,cHeader,;
						lImpAntLP,dDataLP,lVlrZerado,cEntidIni,cEntidFim,cContaIni,cContaFim,;         
						cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,lImpSint,;
						lRecDesp0,cRecDesp,dDtZeraRD,nDivide,lFiltraCC,lFiltraIt,lFiltraCV, cSaldos )
			Else		
				MsgAlert(cMensagem)	
				Return
			EndIf
		EndIf
	Else
		If cHeader == "CT1"	//Se for Balancete Conta/Entidade
			#IFNDEF TOP	//Se for top connect, atualiza sinteticas
				// Monta Arquivo Lendo Plano Padrao - especifico para conta/ENTIDADE
				CtEntConta(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
							cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,;
							cAlias,lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,lImpAntLP,dDataLP,;
							nDivide,lVlrZerado,lNImpMov)	                       
			#ELSE
				If TcSrvType() == "AS/400"                     					
					// Monta Arquivo Lendo Plano Padrao - especifico para conta/ENTIDADE
					CtEntConta(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
							cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,;
							cAlias,lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,lImpAntLP,dDataLP,;
							nDivide,lVlrZerado,lNImpMov)	                       
				
				EndIf
			#ENDIF
			//Atualizacao de sinteticas para codebase e topconnect			
			If lImpSint	//Se atualiza sinteticas
		 		CtCtEntSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda)							
		    EndIf			
		Else
			If !lImp3Ent	.And. !lImp4Ent //Se não for Balancete CC / Conta / Item
				If lImpConta
					#IFNDEF TOP			    
						// Monta Arquivo Lendo Plano Padrao - especifico para conta/ENTIDADE				
						CtContaEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
									cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,nTamCta,;
									cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,lCusto,;
									lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
									nDivide,lVlrZerado,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
									lRecDesp0,cRecDesp,dDtZeraRD)     
					#ELSE														
						If TcSrvType() == "AS/400"
							CtContaEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
									cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,nTamCta,;
									cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,lCusto,;
									lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
									nDivide,lVlrZerado,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
									lRecDesp0,cRecDesp,dDtZeraRD)     					
						EndIf
					#ENDIF					
					
					If lImpSint	//Se atualiza sinteticas
				 		CtEntCtSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,,cEntidIni,cEntidFim,lCttSint)
				 	EndIf
					
				Else
					#IFNDEF TOP				
						CtbSo1Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
								cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cEntidIni,;
								cEntidFim,cMoeda,cSaldos,aSetOfBook,nTamCta,;
								cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,lCusto,;
								lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
								nDivide,lVlrZerado,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
								lRecDesp0,cRecDesp,dDtZeraRD)          							     										
					#ELSE
						If TcSrvType() == "AS/400"                     														
							CtbSo1Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
									cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cEntidIni,;
									cEntidFim,cMoeda,cSaldos,aSetOfBook,nTamCta,;
									cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,lCusto,;
									lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
									nDivide,lVlrZerado,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
									lRecDesp0,cRecDesp,dDtZeraRD)          							     																
						EndIf					
					#ENDIF		 
					
					If lImpSint                                               
						If cAlias == "CT3"
							cIdent := "CTT"
						ElseIf cAlias == "CT4"
							cIdent := "CTD"						
						ElseIf cAlias == "CTI"
							cIdent := "CTH"						
						EndIf					
						CtbCTUSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cIdent)				
					EndIf						
							
				EndIf
			Else	//Se for Balancete CC / Conta / Item				
				If lImp3Ent
					#IFNDEF TOP
						CtbCta2Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
									cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
									cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
									lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
									nDivide,lVlrZerado)				
					#ELSE
						If TcSrvType() == "AS/400"                     									
							CtbCta2Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
										cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
										cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
										lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
										nDivide,lVlrZerado)
					    EndIf
					#ENDIF
					If lImpSint
				 		Ctb3CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)							
				    Endif			
				 ElseIf cAlias == "CTI" .And. lImp4Ent .And. cHeader == "CTT"
					#IFNDEF TOP
						CtbCta3Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
									cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
									cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
									lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
									nDivide,lVlrZerado)				
					#ELSE
						If TcSrvType() == "AS/400" .or. lImpAntLP
							CtbCta3Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
										cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
										cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
										lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
										nDivide,lVlrZerado)
					    EndIf
					#ENDIF	
					If lImpSint
				 		Ctb4CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)							
				    Endif						
				 EndIf				 
			EndIf
		EndIf
	EndIf
Else	
	If cAlias $ 'CTU/CT7' .Or. (!Empty(aSetOfBook[5]) .And. Empty(cAlias))		//So Imprime Entidade ou demonstrativos
		If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
			// Monta Arquivo Lendo Plano Gerencial                                   
			// Neste caso a filtragem de entidades contabeis é desprezada!
			CtbPlGeren(	oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,cAlias,;
						cIdent,lImpAntLP,dDataLP,lVlrZerado,cEntidIni,cEntidFim,aGeren,lImpSint,lRecDesp0,cRecDesp,dDtZeraRD,;
						lMovPeriodo,cSaldos,lPlGerSint,lConsSaldo, cArqAux, lUsaNmVis,@cNomeVis,aSelfil,cQuadroCTB,lDemDRE , dFinalA)
			dbSetOrder(2)
		Else
			//Se nao for for Top Connect
			#IFNDEF TOP 			
				CtSoEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,cMoeda,;
					cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cIdent,;
					lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,;
					dDataLP,nDivide,lVlrZerado,lUsGaap,cMoedConv,cConsCrit,dDataConv,nTaxaConv,lRecDesp0,;
					cRecDesp,dDtZeraRD,cMoedaDsc,aSelFil,lTodasFil)					
			#ELSE
				If TcSrvType() == "AS/400"                     								
					CtSoEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,cMoeda,;
						cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cIdent,;
						lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,;
						dDataLP,nDivide,lVlrZerado,lUsGaap,cMoedConv,cConsCrit,dDataConv,nTaxaConv,lRecDesp0,;
						cRecDesp,dDtZeraRD,cMoedaDsc,aSelFil,lTodasFil)
				EndIf				
			#ENDIF			  
			     
			If lImpSint	//Se atualiza sinteticas			
				Do Case
				Case cAlias =="CT7"
					//Atualizacao de sinteticas para codebase e topconnect			        	
			 		CtContaSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cMoedaDsc)									 									
				Case cAlias == "CTU"			    		
					CtbCTUSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cIdent)
				EndCase
			EndIf
		EndIf
	Else    	//Imprime Relatorios com 2 Entidades 
		If !Empty(aSetOfBook[5])
			MsgAlert(cMensagem)			
			Return
		Else
			If cAlias == 'CTY'		//Se for Relatorio de 2 Entidades filtrado pela 3a Entidade
				Ct2EntFil(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
					cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
					cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,aSelFil,lTodasFil)			
        	ElseIf  cAlias <> 'CVY'
				CtEntComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
					cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
					cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,cFilUsu,aSelFil,lTodasFil,aTmpFil)
			EndIf
		EndIf
	Endif
EndIf


dbSelectArea(cArqAux)

If FieldPos("ORDEMPRN") > 0
	If lCriaInd
		dbSelectArea(cArqAux)
		IndRegua(cArqAux,Left(cArqInd, 7) + "A","ORDEMPRN",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
		If cAlias == "CT7" .OR. cAlias == "CT3"
			IndRegua(cArqAux,Left(cArqInd, 7) + "B","SUPERIOR+CONTA",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
		ElseIf cAlias == "CTU"
			If cIdent == "CTT"
				IndRegua(cArqAux,Left(cArqInd, 7) + "B","CCSUP+CUSTO",,,OemToAnsi(STR0001))  //"Selecionando Registros..."					
			ElseIf cIdent == "CTD"
				IndRegua(cArqAux,Left(cArqInd, 7) + "B","ITSUP+ITEM",,,OemToAnsi(STR0001))  //"Selecionando Registros..."					
			ElseIf cIdent == "CTH"
				IndRegua(cArqAux,Left(cArqInd, 7) + "B","CLSUP+CLVL",,,OemToAnsi(STR0001))  //"Selecionando Registros..."					
			EndIf				
		EndIf
		DbClearIndex()
		dbSetIndex(cArqInd+OrdBagExt())
		dbSetIndex(Left(cArqInd,7)+"A"+OrdBagExt())
		dbSetIndex(Left(cArqInd,7)+"B"+OrdBagExt())
	Endif	
	
	DbSetOrder(1)
	DbGoTop()
	While ! Eof()
		If cAlias == "CT7" .OR. cAlias == "CT3"
			If Empty(SUPERIOR)					
				CtGerSup(CONTA, @nOrdem, cAlias)
			EndIf
		ElseIf cAlias == "CTU"						
			If cIdent == "CTT"
				If Empty(CCSUP)								
					CtGerSup(CUSTO, @nOrdem,"CTU","CTT")						
				EndIf
			ElseIf cIdent == "CTD"
				If Empty(ITSUP)
					CtGerSup(ITEM, @nOrdem,"CTU","CTD")						
				EndIf
			ElseIf cIdent == "CTH"
				If Empty(CLSUP)
					CtGerSup(CLVL, @nOrdem,"CTU","CTH")						
				Endif
			EndIf						
		EndIf
		DbSkip()
	Enddo
	DbSetOrder(2)
Endif

#IFDEF TOP                           
  	CTDelTmpFil()
  	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])
    Next
#ENDIF

RestArea(aSaveArea)

Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CtGerSup    ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 01.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Varre os niveis superiores a partir da entidade passada       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CtbXSal                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CtGerSup(cConta, nOrdem,cAlias,cIdent)

Local aAreaEnt	:= GetArea(), lNivel := .F.
Local cSuperior	:= ""  
Local cCodigo	:= ""

DEFAULT cAlias := "CT7"

If cAlias == "CTU"
	If cIdent == "CTT"
		cCodigo		:= "CUSTO"
		cSuperior	:= "CCSUP"	
	ElseIf cIdent == "CTD"    
		cCodigo		:= "ITEM"
		cSuperior	:= "ITSUP"		
	ElseIf cIdent == "CTH"
		cCodigo		:= "CLVL"
		cSuperior	:= "CLSUP"	
    EndIf
EndIf

DbSetOrder(3)
DbSeek(cConta)

If cAlias == "CT7" .Or. cAlias == "CT3"
	While SUPERIOR = cConta
	
		aAuxArea := GetArea()
		RestArea(aAreaENT)	
	
	    If ! lNivel
			Replace ORDEMPRN With nOrdem ++
			lNivel := .T.
		Endif
		RestArea(aAuxArea)
		CtGerSup(CONTA, @nOrdem,cAlias /*"CT7"*/)
		DbSkip()
	
	EndDo
ElseIf cAlias == "CTU"
	While &(cSuperior) = cConta
	
		aAuxArea := GetArea()
		RestArea(aAreaENT)	
	
	    If ! lNivel
			Replace ORDEMPRN With nOrdem ++
			lNivel := .T.
		Endif
		RestArea(aAuxArea)
		CtGerSup(&(cCodigo), @nOrdem, cAlias,cIdent)
		DbSkip()
	
	EndDo
EndIf
	
RestArea(aAreaENT)

If ! lNivel
	Replace ORDEMPRN With nOrdem ++
Endif                                              

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtSoEntid ³ Autor ³Simone Mie Sato        ³ Data ³ 29.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             ³±±
±±³          ³ oText 	  = Controle da regua                             ³±±
±±³          ³ oDlg  	  = Janela                                        ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 ³±±
±±³          ³ dDataFinal = Data Final de processamento                   ³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       ³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         ³±±
±±³          ³ cMoeda     = Moeda		                                  ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   ³±±
±±³          ³ cAlias     = Alias para regua       	                      ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                    ³±±
±±³          ³ lItem      = Considera Item Contabil?                      ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                    ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico ³±±
±±³          ³ lAtSldCmp  = Indica se deve chamar rot atua. saldo composto³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)           ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)              ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?          ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                   ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtSoEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidfim,;
					cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,cIdent,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,;
					nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,;
					lUsGaap,cMoedConv,cConsCrit,dDataConv,nTaxaConv,lRecDesp0,cRecDesp,;
					dDtZeraRD,cMoedaDsc,aSelFil,lTodasFil)

Local aSaveArea 	:= GetArea()
Local aSldRecDes	:= {}

Local nPos			:= 0
Local nDigitos		:= 0
local nSaldoAnt 	:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAtu 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nMovimento	:= 0
Local nSldAnt		:= 0
Local nSldAtu		:= 0
Local nRegTmp   	:= 0
Local nTamDesc		:= ""
Local nCont			:= 0
Local nTotal		:= 0 
Local nMeter		:= 0
Local nSldRDAtuD	:= 0
Local nSldRDAtuC	:= 0
Local nSldAtuRD		:= 0

Local cMascara 		:= ""
Local cEntidSup			//Codigo da Entidade Superior(Conta,C.Custo,Item ou Classe de valor)
Local cDesc
Local cCodEnt		:= ""	//Codigo da entidade (conta, c.custo, item ou classe de valor)
Local cOrigem                                         
Local cMensagem	:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local cCodigo

Local lSemestre 	:= FieldPos("SALDOSEM") > 0		// Saldo por semestre
Local lPeriodo0		:= FieldPos("SALDOPER") > 0		// Saldo dois periodos anteriores

Local oProcess

Local dMinData	                                      

#IFDEF TOP
	Local nMin			:= 0
	Local nMax			:= 0 
#ENDIF

cIdent	  	:= Iif(cIdent	== Nil,'',cIdent)                       
lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp	:= ""   
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")
DEFAULT cMoedaDsc	:= '01'
DEFAULT aSelFil     := {}
DEFAULT lTodasFil   := .F.

If ValType(oMeter) == "O"
	oMeter:SetTotal((cAlias)->(RecCount()))
	oMeter:Set(0)
EndIf

If cAlias == 'CT7'
	If !Empty(aSetOfBook[2])
		cMascara	:= aSetOfBook[2]
	EndIf
ElseIf cAlias	== 'CTU'
	Do Case
	Case cIdent == 'CTT'
		cMascara	:= aSetOfBook[6]			
		cOrigem		:= 'CT3'		
	Case cIdent	== 'CTD'
		cMascara	:= aSetOfBook[7]			            		
		cOrigem		:= 'CT4'		
	Case cIdent == 'CTH'			
		cMascara	:= aSetOfBook[8]	   
		cOrigem		:= 'CTI'		
	EndCase	
EndIf	

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

If cAlias == 'CTU'
	If !lAtSldBase	//Se os saldos nao foram atualizados na dig. lancamentos 
					//Chama rotina de atualizacao de saldos basicos						
		dIniRep := ctod("")
	  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
			//Chama Rotina de Atualizacao de Saldos Basicos.
			oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
			oProcess:Activate()						
		EndIf
	EndIf	

	//Verificar se tem algum saldo a ser atualizado
	If cOrigem = 'CT3'                                                                      
		Ct360Data('CT3','CTU',@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	Else
		Ct360Data(cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	EndIf

	//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
	//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
	//tabelas de saldos compostos.
	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos no relatorio
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
		oProcess:Activate()		
	Else
		If !Empty(dMinData)
			MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
											//atraves da rotina de saldos compostos	
			Return
		EndIf    
	EndIf

	Do Case
	Case cIdent == 'CTT'   
		cCodEnt		:= 'CUSTO'
		cCodEntSup	:= 'CCSUP'
		nTamDesc	:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
	Case cIdent=='CTD'     
		cCodEnt		:= 'ITEM'
		cCodEntSup  := 'ITSUP'
		nTamDesc	:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))	
	Case cIdent =='CTH'    
		cCodEnt		:= 'CLVL'
		cCodEntSup  := 'CLSUP'     
		nTamDesc	:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
	EndCase

	dbSelectArea(cIdent)
	dbSetOrder(1)
	MsSeek(xFilial()+cEntidIni,.T.)

	While 	!Eof() .And. &(cIdent + "_FILIAL") == xFilial() .And.;	
			&(cIdent + "_" + cCodEnt) >= cEntidIni .And.;
			&(cIdent + "_" + cCodEnt) <= cEntidFim

        cCodigo :=  &(cIdent + "_" + cCodEnt)		// Codigo Atual
		If !Empty(aSetOfBook[1]) .And. !(aSetOfBook[1] $ &(cIdent+"_BOOK"))
			dbSkip()
			Loop
		Endif                  

		//Caso faca filtragem por segmento de item,verifico se esta dentro 
		//da solicitacao feita pelo usuario. 
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(cCodigo,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If 	Substr(cCodigo,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(cCodigo,nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf		
                                       
		aSaldoAnt := SaldoCTU(cIdent,cCodigo,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
		aSaldoAtu := SaldoCTU(cIdent,cCodigo,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)

		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
		nSldAnt		:= nSaldoAntC - nSaldoAntD			
	
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5] 
		nSldAtu		:= nSaldoAtuC - nSaldoAtuD			
	
		nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
		nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC

	    If nDivide > 1
			nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
			nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
		EndIf
		nMovimento	:= nSaldoCrd-nSaldoDeb

		If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
    		dbSkip()
    		Loop
	    EndIf	
	    
		If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			If CtbExDtFim(cIdent) 			
				//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
				//relatorio for maior, nao ira imprimir a entidade. 
  				If !CtbVlDtFim(cIdent,dDataIni) 				                                 					
// 				If !Empty(CT1->CT1_DTEXSF) .And. (dtos(dDataIni) > DTOS(CT1->CT1_DTEXSF))  
					dbSelectArea(cIdent)
					dbSkip()
					Loop																
				EndIf                                                       
			EndIf
		EndIf
	    
	    

		cDesc := &(cIdent+"->"+cIdent+"_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := &(cIdent+"->"+cIdent+"_DESC01")
		Endif

		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(cCodigo)
			dbAppend()   
			If cIdent == 'CTT'
				Replace CUSTO   	With cCodigo
				Replace DESCCC		With cDesc
				Replace TIPOCC 		With CTT->CTT_CLASSE			
				Replace CCSUP 		With CTT->CTT_CCSUP	
				Replace CCRES		With CTT->CTT_RES	
			ElseIf cIdent == 'CTD'
				Replace ITEM 		With cCodigo
				Replace DESCITEM	With cDesc
				Replace TIPOITEM 	With CTD->CTD_CLASSE
				Replace ITSUP  		With CTD->CTD_ITSUP		
				Replace ITEMRES		With CTD->CTD_RES
			ElseIf cIdent == 'CTH'
				Replace CLVL    	 With cCodigo
				Replace DESCCLVL	 With cDesc
				Replace TIPOCLVL 	 With CTH->CTH_CLASSE
				Replace CLSUP    	 With CTH->CTH_CLSUP
				Replace CLVLRES		 With CTH->CTH_RES
			EndIf
		EndIf           

		If nDivide > 1		
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont
		EndIf	
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace SALDOANT 	With aSaldoAnt[6]		// Saldo anterior
		Replace SALDOANTDB	With aSaldoAnt[7]		// Saldo anterior debito
		Replace SALDOANTCR	With aSaldoAnt[8]		// Saldo anterior credito	
		Replace SALDOATU 	With aSaldoAtu[1]		// Saldo Atual           
		Replace SALDOATUDB	With aSaldoatu[4]		// Saldo Atual debito
		Replace SALDOATUCR	With aSaldoAtu[5]		// saldo atual credito
	
		Replace  SALDODEB	With nSaldoDeb				// Saldo Debito
		Replace  SALDOCRD	With nSaldoCrd				// Saldo Credito
	
		If !lNImpMov
			Replace MOVIMENTO With nMovimento
		Endif
		dbSelectArea(cIdent)
		dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"		
    			oMeter:Set(nMeter)				
   			EndIf
   		EndIf
	Enddo   
ElseIf cAlias == 'CT7'//SE FOR BALANCETE POR CONTA
	//Se os saldos basicos nao foram atualizados na dig. lancamentos
	
    If !lAtSldBase
		dIniRep := ctod("")
	  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
			//Chama Rotina de Atualizacao de Saldos Basicos.
			oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
			oProcess:Activate()						
		EndIf
	Endif	
	
	dbSelectArea("CT1")
	dbSetOrder(3)

	// Posiciona na primeira conta analitica
	MsSeek(xFilial()+"2"+cEntidIni,.T.)

	While !Eof() .And. 	CT1->CT1_FILIAL == xFilial() .And.;
				CT1->CT1_CONTA <= cEntidFim .And. CT1_CLASSE != "1"

		// Grava conta analitica
		cConta 	:= CT1->CT1_CONTA

		// Conta nao pertencera ao arquivo pois sera filtrado pelo Set Of Book 
		// Escolhido 
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ CT1->CT1_BOOK)
				CT1->(dbSkip())
				Loop
			EndIf
		EndIf		

	
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(CT1->CT1_CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(CT1->CT1_CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(CT1->CT1_CONTA,nPos,nDigitos) > Alltrim(cSegFim)
					CT1->(dbSkip())
					Loop
				EndIf	
			Endif
		EndIf	
	
		aSaldoAnt := SaldoCT7(cConta,dDataIni,cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP)
		aSaldoAtu := SaldoCT7(cConta,dDataFim,cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP)
		
	    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
		If lRecDesp0 .And. Subs(cConta,1,1) $ cRecDesp		
			aSldRecDes	:= SaldoCT7(cConta,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.)		
			nSldRDAtuD	:=	aSldRecDes[4] 
			nSldRDAtuC	:=	aSldRecDes[5]
			nSldAtuRD	:= nSldRDAtuC - nSldRDAtuD			
                                                
			aSaldoAtu[1] -= nSldAtuRD
			aSaldoAtu[4] -=	nSldRDAtuD
			aSaldoAtu[5] -=	nSldRDAtuC 	
			aSaldoAnt[6] -= nSldAtuRD
			aSaldoAnt[7] -=	nSldRDAtuD
			aSaldoAnt[8] -=	nSldRdAtuC			
		EndIf                        

		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
	
		nSldAnt		:= nSaldoAntC - nSaldoAntD		
	
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5] 
		nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
		nSaldoDeb  := nSaldoAtuD - nSaldoAntD
		nSaldoCrd  := nSaldoAtuC - nSaldoAntC
		       
	    If nDivide > 1
			nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
			nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
		EndIf
		
		nMovimento	:= nSaldoCrd-nSaldoDeb

		If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			dbSkip()
    		Loop
	    EndIf	
	    
		If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			If CtbExDtFim("CT1") 			
				//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
				//relatorio for maior, nao ira imprimir a entidade. 
 				If !Empty(CT1->CT1_DTEXSF) .And. (dtos(dDataIni) > DTOS(CT1->CT1_DTEXSF))  
					dbSelectArea("CT1")
					dbSkip()
					Loop																
				EndIf                                                       
			EndIf
		EndIf
	    

		If !Empty(cMoedaDsc)
			cDesc 		:= &("CT1->CT1_DESC"+cMoedaDsc)
		Else
			cDesc 		:= &("CT1->CT1_DESC"+cMoeda)		
		EndIf
		
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc 	:= CT1->CT1_DESC01
		Endif
		nTamDesc    := Len(CriaVar("CT1->CT1_DESC"+cMoeda))
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(xFilial()+cConta)
			dbAppend()
			Replace CONTA 		With cConta
			Replace SUPERIOR	With CT1->CT1_CTASUP
			Replace DESCCTA		With cDesc
			Replace TIPOCONTA 	With CT1->CT1_CLASSE
			Replace CTARES    	With CT1->CT1_RES
			Replace NORMAL    	With CT1->CT1_NORMAL
			Replace GRUPO		With CT1->CT1_GRUPO
			Replace ESTOUR 		With CT1->CT1_ESTOUR
		EndIf
		
        If nDivide > 1
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont
		EndIf

		//Se for Relatorio US Gaap
		If lUsGaap
			nSlAntGap	:= aSaldoAnt[6]		// Saldo Anterior
			nSlAntGapD	:= aSaldoAnt[7]		// Saldo anterior debito
			nSlAntGapC	:= aSaldoAnt[8]		// Saldo anterior credito	
			nSlAtuGap	:= aSaldoAtu[1]		// Saldo Atual           
			nSlAtuGapD	:= aSaldoatu[4]		// Saldo Atual debito
			nSlAtuGapC	:= aSaldoatu[5]		// Saldo Atual credito
            nSlDebGap	:= nSaldoDeb		// Saldo Debito
            nSlCrdGap	:= nSaldoCrd		// Saldo Credito
		
			If cConsCrit == "5"	//Se for Criterio do Plano de Contas
				cCritPlCta	:= Ctr045Med(cMoedConv)
			EndIf

			If cConsCrit $ "123" .Or. (cConsCrit == "5" .And. cCritPlCta $ "123")
				If cConsCrit == "5"					
					aSaldoAnt[6]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGap)					
					aSaldoAnt[7]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapD)										
					aSaldoAnt[8]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapC)					
					aSaldoAtu[1]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAtuGap)					
					aSaldoAtu[4]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAtuGapD)					
					aSaldoAtu[5]	:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlAntGapC)									
					nSaldoDeb		:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlDebGap)									
					nSaldoCrd		:= CtbConv(cCritPlCta,dDataConv,cMoedConv,nSlCrdGap)														
				Else
					aSaldoAnt[6]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGap)					
					aSaldoAnt[7]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapD)										
					aSaldoAnt[8]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapC)					
					aSaldoAtu[1]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAtuGap)					
					aSaldoAtu[4]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAtuGapD)					
					aSaldoAtu[5]	:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlAntGapC)									
					nSaldoDeb		:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlDebGap)									
					nSaldoCrd		:= CtbConv(cConsCrit,dDataConv,cMoedConv,nSlCrdGap)													
				EndIf        
			ElseIf cConsCrit == "4" .Or. (cConsCrit == "5" .And. cCritPlCta == "4")	
				aSaldoAnt[6]	:= nSlAntGap/nTaxaConv
				aSaldoAnt[7]	:= nSlAntGapD/nTaxaConv 
				aSaldoAnt[8]	:= nSlAntGapC/nTaxaConv 
				aSaldoAtu[1]	:= nSlAtuGap/nTaxaConv 
				aSaldoAtu[4]	:= nSlAtuGapD/nTaxaConv 
				aSaldoAtu[5]	:= nSlAtuGapC/nTaxaConv  
				nSaldoDeb		:= nSlDebGap/nTaxaConv
				nSaldoCrd		:= nSlCrdGap/nTaxaConv			
			EndIf			
		EndIf		        		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace SALDOANT 	With aSaldoAnt[6]		// Saldo anterior
		Replace SALDOANTDB	With aSaldoAnt[7]		// Saldo anterior debito
		Replace SALDOANTCR	With aSaldoAnt[8]		// Saldo anterior credito
		Replace SALDOATU 	With aSaldoAtu[1]		// Saldo Atual
		Replace SALDOATUDB	With aSaldoatu[4]		// Saldo Atual debito
		Replace SALDOATUCR	With aSaldoAtu[5]		// saldo atual credito
	
		If lSemestre		// Saldo por semestre
			nSaldoSem	:= SaldoCT7(cConta,dSemestre,cMoeda,cSaldos,,lImpAntLP,dDataLP)
			nSaldoSem 	:= Round(NoRound((nSaldoSem/nDivide),3),2)
			Replace SALDOSEM With nSaldoSem
		Endif

		If lPeriodo0		// Saldo Periodo determinado
			nSaldoPer	:= SaldoCT7(cConta,dPeriodo0,cMoeda,cSaldos,,lImpAntLP,dDataLP)
			nSaldoPer	:= Round(NoRound((nSaldoPer/nDivide),3),2)
			Replace SALDOPER With nSaldoPer			
		Endif
	
		Replace  SALDODEB	With nSaldoDeb				// Saldo Debito
		Replace  SALDOCRD	With nSaldoCrd				// Saldo Credito	                                              
		
		If !lNImpMov
			Replace MOVIMENTO With SALDOCRD-SALDODEB
		Endif
    	
		dbSelectArea("CT1")
		dbSetOrder(3)
		dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"		
	    		oMeter:Set(nMeter)
	   		EndIf
   		EndIf
	EndDo	
	
EndIf
RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtAtSldCmp³ Autor ³ Simone Mie Sato       ³ Data ³ 07.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza saldos compostos a partir dos relatorios.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtAtSldCmp(oObj,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,;
					cFilDe,cFilate,lCusto,lItem,lClVl,lAtSldBase,dDataFim,aAtSldCmp,;
					cFilX,aSelFil,lTodasFil,aTmpFil)
Local aSaveArea	:= GetArea()
Local nInicio	:= Val(cMoeda)	
Local nFinal	:= Val(cMoeda)
DEFAULT aSelFil   := {}
DEFAULT lTodasFil := .F.

cOrigem	:= Iif(cOrigem == Nil,"",cOrigem)
cFilX	:= Iif(cFilX == Nil,cFilAnt,cFilX)

#IFDEF TOP
	If TcSrvType() != "AS/400"					
		//If cOrigem == 'CT3'
		//	Ct360Query('CT3','CTU',cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,lCusto,lItem,lClVl,dMinData,oObj,@nMin,@nMax,, .T.,, dDataFim,aAtSldCmp)
		//Else 
		Ct360Query(cOrigem,cAlias,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,lCusto,lItem,lClVl,dMinData,oObj,,cFilX,aSelFil,lTodasFil,aTmpFil)
		Ct360GrSld(Val(cMoeda),Val(cMoeda),cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,cOrigem,cAlias,,,cFilX,,aSelFil,lTodasFil)
		Ct360Flag(cOrigem,cAlias,dMinData,cMoeda,cMoeda,cSaldos,.T.,cFilDe,cFilAte,oObj,aSelFil,lTodasFil)      
		//EndIf
	Else
#ENDIF
	
	Do Case
	Case cOrigem == 'CT3'
		Ct360Del("CTU","CTT",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,3,,,,cFilX,aSelFil,lTodasFil)					
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CT3","CTU",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTU","CTT",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)
	Case cOrigem == 'CT4'
		Ct360Del("CTU","CTD",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,3,,,,cFilX,aSelFil,lTodasFil)								
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CT4","CTU",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTU","CTD",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)			
		Ct360Del("CTV",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,5,,,,cFilX,aSelFil,lTodasFil)								
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CT4","CTV",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTV",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)			
	Case cOrigem == 'CTI'
		Ct360Del("CTU","CTH",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,3,,,,cFilX,aSelFil,lTodasFil)								
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CTI","CTU",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTU","CTH",cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)			
		Ct360Del("CTW",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,5,,,,cFilX,aSelFil,lTodasFil)								
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CTI","CTW",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTW",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)						
		Ct360Del("CTX",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,5,,,,cFilX,aSelFil,lTodasFil)													
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CTI","CTX",dMinData,,cFilX,,aSelFil,lTodasFil)
		Ct360Fim("CTX",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)			
		Ct360Del("CTY",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,5,,,,cFilX,aSelFil,lTodasFil)													
		Ct360GrSld(nInicio,nFinal,cSaldos,cMoeda,cMoeda,cFilDe,cFilAte,oObj,"CTI","CTY",dMinData,,cFilX,,aSelFil,lTodasFil)											
		Ct360Fim("CTY",,cFilde,cFilAte,cMoeda,cMoeda,cSaldos,dMinData,oObj,2,cFilX,aSelFil,lTodasFil)							
	EndCase
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtContaEnt³ Autor ³ Simone Mie Sato       ³ Data ³ 28.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Entidade / Conta   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             ³±±
±±³          ³ oText 	  = Controle da regua                             ³±±
±±³          ³ oDlg  	  = Janela                                        ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 ³±±
±±³          ³ dDataFinal = Data Final de processamento                   ³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       ³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         ³±±
±±³          ³ cMoeda     = Moeda		                                  ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   ³±±
±±³          ³ cAlias     = Alias para regua       	                      ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                    ³±±
±±³          ³ lItem      = Considera Item Contabil?                      ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                    ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico ³±±
±±³          ³ lAtSldCmp  = Indica se deve chamar rot atua. saldo composto³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)           ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)              ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?          ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                   ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario³±±
±±³          ³ cSegmentoG = Filtra por Segmento	(CC/Item ou ClVl)         ³±±
±±³          ³ cSegIniG = Segmento Inicial		                          ³±±
±±³          ³ cSegFimG = Segmento Final  		                          ³±±
±±³          ³ cFiltSegmG = Segmento Contido em  	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtContaEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
					cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,;
					nTamDesc,cSegmento,	cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,;
					lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,;
					lImpAntLP,dDataLP,nDivide,lVlrZerado,cSegmentoG,;
					cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
					lRecDesp0,cRecDesp,dDtZeraRD)     

Local cEntid
Local cContaSup
Local cDesc
Local aSaveArea := GetArea()
Local cMascara  := aSetOfBook[2] //VERIFICAR
local nSaldoAnt := 0
Local nSaldoDeb := 0
Local nSaldoCrd := 0
Local nSaldoAtu := 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nSaldoAtuC:= 0
Local nSldAnt	:= 0
Local nSldAtu	:= 0
Local nPos		:= 0
Local nDigitos	:= 0
Local nRegTmp   := 0
Local nMovimento:= 0 
Local nOrder1	:= 0                                  
Local nOrder2	:= 0
Local bCond1	:= {||.F.}
Local bCond2	:= {||.F.}
Local cCodEnt	:= ""
Local cCCIni	:= ""
Local cCCFim	:= ""
Local cCusIni	:= ""
Local cCusFim	:= ""
Local cItIni	:= ""
Local cItFim	:= ""
Local cItemIni	:= ""
Local cItemFim	:= ""
Local cCodRes	:= ""
Local cCodEntRes:= ""              
Local cTipoEnt	:= ""                  
Local cCodTpEnt := ""
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM")) 
Local nTamCta	:= Len(CriaVar("CT1_CONTA"))
Local cDescEnt	:= ""
Local cCadAlias	:= ""
Local nCont		:= 0 
Local nTotal	:= 0 
Local cMascaraG := aSetOfBook[If(cAlias = 'CT3', 6, If(cAlias = 'CT4', 7, 8))]
Local nPosG		:= 0
Local nDigitosG	:= 0, cSuperior := "", cIndice := "", cCpoSup := "", cCadastro := ""
Local cEntidG	:= ""
Local cDtExsf	:= ""
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local aSldRecDes	:= {}
Local nSldRDAtuD	:=	0
Local nSldRDAtuC	:=	0
Local nSldAtuRD		:=	0

#IFDEF TOP
	Local cCondCT1	:= ""     
	Local cCondFil	:= ""
	Local cCondEnt	:= ""     
	Local cContaEnt	:= ""                           	
	Local cEstour	:= ""        	
	Local cFilCT1	:= ""	
	Local cOrderBy	:= ""	
	Local cQuery 	:= ""	
	Local cSelect	:= ""          	
	Local nMin		:= 0	
	Local nMax		:= 0			
	Local oProcess	
#ENDIF
Local nMeter	:= 0

lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")


// Verifica Filtragem por Segmento da  Conta
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

// Verifica Filtragem por Segmento da  Conta
If !Empty(cSegmentoG)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascaraG)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascaraG
			nPosG += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmentoG
				nPosG -= Val(CTM->CTM_DIGITO)
				nPosG ++
				nDigitosG := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

#IFDEF TOP                                              
	//So ira executar as querys se o balancete for ITEM/CONTA ou CLVL/CONTA
	If TcSrvType() != "AS/400" .And. cAlias $ 'CT3/CT4/CTI'
		//Se os saldos basicos nao foram atualizados na dig. lancamentos contab. 
		If !lAtSldBase
			dIniRep := ctod("")
		  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
				//Chama Rotina de Atualizacao de Saldos 
				oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
				oProcess:Activate()						
			EndIf
		EndIf                       
	
		If cAlias == "CT3"
			cFilEnt 	:=	Iif(Empty(xFilial("CTT")),"C","E")		
			cCadAlias   := "CTT"
			cSelect		:= "ARQ.CT3_CUSTO CODENT, CAD.CTT_RES ENTRES, CAD.CTT_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTT_CCSUP ENTSUP, CAD.CTT_CLASSE ENTCLASSE, "
			If CtbExDtFim("CTT") 
				cSelect += "CAD.CTT_DTEXSF CTTDTEXSF, "			
			EndIf
			cSelect		+= "CAD.CTT_DESC" + cMoeda+ " DESCENT "   
			cCondEnt	:= " ARQ.CT3_CUSTO BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 
			cCondEnt   	+= " ( ARQ.CT3_CUSTO = CAD.CTT_CUSTO " 
			cOrderBy	:= " ARQ.CT3_CUSTO, ARQ.CT3_CONTA"    
		ElseIf cAlias == "CT4"
			cFilEnt 	:=	Iif(Empty(xFilial("CTD")),"C","E")		
			cCadAlias   := "CTD"                                       
			cSelect		:= "ARQ.CT4_ITEM CODENT, CAD.CTD_RES ENTRES, CAD.CTD_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTD_ITSUP ENTSUP, CAD.CTD_CLASSE ENTCLASSE, "
			If CtbExDtFim("CTD") 
				cSelect += "CAD.CTD_DTEXSF CTDDTEXSF, "			
			EndIf			
			cSelect		+= "CAD.CTD_DESC" + cMoeda+ " DESCENT "   
			cCondEnt	:= " ARQ.CT4_ITEM BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 
			If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
				cCondEnt += " 	CAD.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' AND  "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
			Endif			
			cCondEnt   	+= " ( ARQ.CT4_ITEM = CAD.CTD_ITEM " 
			cOrderBy	:= " ARQ.CT4_ITEM, ARQ.CT4_CONTA"    
		ElseIf cAlias == "CTI"			
			cFilEnt		:=	Iif(Empty(xFilial("CTH")),"C","E")
			cCadAlias	:= "CTH"
			cSelect		:= "ARQ.CTI_CLVL CODENT, CAD.CTH_RES ENTRES, CAD.CTH_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTH_CLSUP ENTSUP, CAD.CTH_CLASSE ENTCLASSE, "
			If CtbExDtFim("CTH") 
				cSelect += "CAD.CTH_DTEXSF CTHDTEXSF, "			
			EndIf			
			cSelect		+= "CAD.CTH_DESC" + cMoeda+ " DESCENT "   			
			cCondEnt	:= " ARQ.CTI_CLVL BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 			
			cCondEnt   	+= " ( ARQ.CTI_CLVL = CAD.CTH_CLVL " 
			cOrderBy	:= " ARQ.CTI_CLVL, ARQ.CTI_CONTA"
		EndIf

		cFilCT1 :=	Iif(Empty(xFilial("CT1")),"C","E")
		
		If cFilEnt == "E"		//Se for Exclusivo
			cCondFil := " AND ARQ."+cCadAlias+"_FILIAL = '" + xFilial(cCadAlias) +"' ) AND "
		Else                                                  
			cCondFil := " ) AND " 
		EndIf			

		If cFilCT1 == "E"		//Se for Exclusivo
			cCondCT1 := " AND ARQ."+cAlias+"_FILIAL = '" + xFilial("CT1") +"' ) AND "
		Else                                                  
			cCondCT1 := " ) AND " 
		EndIf			
		
		cEstour	:= " CT1.CT1_ESTOUR ESTOUR, "             
		
		If CtbExDtFim( "CT1" ) 
			cDtExsf+= "     CT1_DTEXSF CT1DTEXSF, " 
		EndIf

		
		cOrder := SqlOrder(indexKey())
		cContaEnt := "cContaEnt"   		
	
		cQuery := "SELECT DISTINCT ARQ."+cAlias+"_FILIAL FILIAL, ARQ."+cAlias+"_CONTA CONTA, "
		cQuery += "CT1.CT1_RES CTARES, CT1.CT1_BOOK CTBOOK, CT1.CT1_CTASUP CTASUP, CT1.CT1_CLASSE CTACLASSE, CT1.CT1_NORMAL CTANORMAL, CT1.CT1_GRUPO CTAGRUPO, "		  
		cQuery += "CT1.CT1_DESC" + cMoeda+ " DESCCTA, "   		
		cQuery += cDtExsf		
		//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
		////////////////////////////////////////////////////////////
		cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
		If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
			aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
			nStruLen := Len(aStrSTRU)						
			For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
				cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
			Next
		Endif                
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
		////////////////////////////////////////////////////////////				
		cQuery += cEstour
		cQuery += cSelect
		cQuery += "FROM " + RetSqlName(cAlias)+" ARQ ,"
		cQuery += " " + RetSqlName(cCadAlias)+" CAD ,"
		cQuery += " " + RetSqlName("CT1")+" CT1 "
		cQuery += "WHERE CT1_CLASSE = '2' AND ARQ."+cAlias+"_FILIAL = '" + xFilial(cAlias) + "'" 
		cQuery += " AND ARQ."+cAlias+"_MOEDA ='"+cMoeda+"' " 
		cQuery += " AND (ARQ."+cAlias+"_CONTA = CT1.CT1_CONTA " 		
		cQuery += cCondCT1                                      
		cQuery += cCondEnt
		cQuery += cCondFil 				
		If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
			cQuery += " CT1.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' AND  "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
		Endif					
		cQuery += "ARQ."+cAlias+"_CONTA BETWEEN '" + cContaIni + "' AND '" + cContaFim + "' AND " 				
		cQuery += "ARQ."+cAlias+"_TPSALD ='"+cSaldos+"' AND "
		cQuery += "ARQ.D_E_L_E_T_ = ' ' AND CAD.D_E_L_E_T_ = ' ' "				
		cQuery += "ORDER BY "
		cQuery += cOrderBy		
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cContaEnt" ) <> 0 )
			dbSelectArea ( "cContaEnt" )
			dbCloseArea ()
		Endif            
		
	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cContaEnt,.T.,.F.)
		aStru := (cAlias)->(dbStruct())		
		
		If CtbExDtFim("CT1") 
			TCSetField(cContaEnt,"CT1DTEXSF","D",8,0)	
		EndIf         
		
		If cAlias == "CT3"
			If CtbExDtFim("CTT") 
				TCSetField(cContaEnt,"CTTDTEXSF","D",8,0)	
			EndIf
		ElseIf cAlias == "CT4"		
			If CtbExDtFim("CTD") 
				TCSetField(cContaEnt,"CTDDTEXSF","D",8,0)	
			EndIf
		ElseIf cAlias == "CTI"
			If CtbExDtFim("CTH") 
				TCSetField(cContaEnt,"CTHDTEXSF","D",8,0)	
			EndIf
		EndIf 
		
		dbSelectArea(cContaEnt)
		If ValType(oMeter) == "O"		
			oMeter:SetTotal((cCadAlias)->(RecCount())+CT1->(RecCount()))
			oMeter:Set(0)
		EndIf
		While !Eof()						
	
			If !Empty(aSetOfBook[1])	
				If !(aSetOfBook[1] $ cContaEnt->CTBOOK)
				 	dbSelectArea(cContaEnt)
					dbSkip()
					Loop
				EndIf
			Endif                 			
			
			If !Empty(cFilUSU)
				If !(&("CCONTAENT->("+cFILUSU+")"))				
				 	dbSelectArea(cContaEnt)
					dbSkip()
					Loop
				Endif       				
			EndIf
			
			//Caso faca filtragem por segmento de item,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(cContaEnt->CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSelectArea(cContaEnt)
						dbSkip()
						Loop
					EndIf	
				Else
 					If Substr(cContaEnt->CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(cContaEnt->CONTA,nPos,nDigitos) > Alltrim(cSegFim)
						dbSelectArea(cContaEnt)						
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	

			//Caso faca filtragem por segmento gerencial,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmentoG)
				If Empty(cSegIniG) .And. Empty(cSegFimG) .And. !Empty(cFiltSegmG)
					If  !(Substr(cContaEnt->CODENT,nPosG,nDigitosG) $ (cFiltSegmG) ) 
						dbSelectArea(cContaEnt)
						dbSkip()
						Loop
					EndIf	
				Else
 					If Substr(cContaEnt->CODENT,nPosG,nDigitosG) < Alltrim(cSegIniG) .Or. ;
						Substr(cContaEnt->CODENT,nPosG,nDigitosG) > Alltrim(cSegFimG)
						dbSelectArea(cContaEnt)						
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	

			//Para calculo do saldo anterior em TopConnect, foi criada uma nova funcao
			//devido a criacao das querys.				        
			aSaldo	 := SldTopEnt(cAlias,cContaEnt->CODENT,cContaEnt->CONTA,;
						dDataIni,dDataFim,Val(cMoeda),cSaldos,lImpAntLp,dDataLp) 						            						

			nSaldoAntD 	:= aSaldo[7]
			nSaldoAntC 	:= aSaldo[8]
			nSldAnt		:= nSaldoAntC - nSaldoAntD
	
			nSaldoAtuD 	:= aSaldo[4]
			nSaldoAtuC 	:= aSaldo[5]             
			nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
			nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
			nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC
			
		    If nDivide > 1
				nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
				nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
			EndIf
			
			nMovimento	:= nSaldoCrd-nSaldoDeb
			
			If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				dbSkip()
				Loop
			EndIf		
			
			If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				
				If CtbExDtFim("CT1") 
					//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
					//relatorio for maior, nao ira imprimir a entidade. 
		 			If !Empty(cContaEnt->CT1DTEXSF) .And. (dtos(dDataIni) > DTOS(cContaEnt->CT1DTEXSF))  
						dbSelectArea(cContaEnt)
						dbSkip()
						Loop													
					EndIf
				EndIf				
	
				If CtbExDtFim(cCadAlias) 
		 			If !Empty(cContaEnt->&((cCadAlias)+"DTEXSF")) .And. (dtos(dDataIni) > DTOS(cContaEnt->&((cCadAlias)+"DTEXSF")))
						dbSelectArea(cContaEnt)
						dbSkip()
						Loop													
					EndIf			
				EndIf               
			EndIf   		
			
			
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cContaEnt->CODENT+cContaEnt->CONTA)
				dbAppend()
				Replace CONTA 		With cContaEnt->CONTA
				If Empty(DESCCTA)
					CT1->(MsSeek(xFilial("CT1") + cContaEnt->CONTA))
					Replace DESCCTA With CT1->CT1_DESC01
				Else
					Replace DESCCTA With cContaEnt->DESCCTA
				Endif				
 				Replace NORMAL    	With cContaEnt->CTANORMAL
 				Replace TIPOCONTA 	With cContaEnt->CTACLASSE
				Replace GRUPO		With cContaEnt->CTAGRUPO
				Replace CTARES		With cContaEnt->CTARES
				Replace SUPERIOR	With cContaEnt->CTASUP
				Replace ESTOUR 		With cContaEnt->ESTOUR
				If cAlias == 'CT3'
					Replace CUSTO		With cContaEnt->CODENT
					Replace CCRES		With cContaEnt->ENTRES
					Replace TIPOCC  	With cContaEnt->ENTCLASSE
					If Empty(DESCCC)
						CTT->(MsSeek(xFilial("CTT") + cContaEnt->CODENT))
						Replace DESCCC 	With CTT->CTT_DESC01
					Else
						Replace DESCCC  With cContaEnt->DESCENT
					Endif				
				ElseIf cAlias == 'CT4'
					Replace ITEM 		With cContaEnt->CODENT
					Replace ITEMRES		With cContaEnt->ENTRES
					Replace TIPOITEM	With cContaEnt->ENTCLASSE
					Replace DESCITEM	With cContaEnt->DESCENT
					If Empty(DESCITEM)
						CTD->(MsSeek(xFilial("CTD") + cContaEnt->CODENT))
						Replace DESCITEM With CTD->CTD_DESC01
					Else
						Replace DESCITEM With cContaEnt->DESCENT
					Endif				
				ElseIf cAlias == 'CTI'
					Replace CLVL 		With cContaEnt->CODENT
					Replace CLVLRES		With cContaEnt->ENTRES
					Replace TIPOCLVL	With cContaEnt->ENTCLASSE

					If Empty(DESCCLVL)
						CTH->(MsSeek(xFilial("CTH") + cContaEnt->CODENT))
						Replace DESCCLVL With CTH->CTH_DESC01
					Else
						Replace DESCCLVL With cContaEnt->DESCENT
					Endif				
				EndIf
			EndIf       
		    
			If nDivide > 1
				For nCont := 1 To Len(aSaldo)
					aSaldo[nCont] := Round(NoRound((aSaldo[nCont]/nDivide),3),2)
				Next nCont		
			EndIf	
						
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace SALDOANT With aSaldo[6]
			Replace SALDOATU With aSaldo[1]			
			Replace  SALDODEB	With nSaldoDeb				// Saldo Debito
			Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
		    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
			If lRecDesp0 .And. Subs(cArqTmp->CONTA,1,1) $ cRecDesp		
						
				If cAlias == "CT7"
					aSldRecDes	:= SaldoCT7(cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.)		
				ElseIf cAlias == "CT3" 
					aSldRecDes	:= SaldoCT3(cArqTmp->CONTA,cArqTmp->CUSTO,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.)									
				ElseIf cAlias == "CT4" 
					cCCIni		:= ""
					cCCFim		:= Repl("Z",nTamCC)
					aSldRecDes	:= SaldTotCT4(cArqTmp->ITEM,cArqTmp->ITEM,cCCIni,cCCFim,cArqTmp->CONTA,cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos)																								
				Elseif cAlias == "CTI" 
					cCCIni		:= ""
					cCCFim		:= Repl("Z",nTamCC)
								
					cItIni  	:= ""
					cItFim   	:= Repl("z",nTamItem)
					
					aSldRecDes := SaldTotCTI(cArqTmp->CLVL,cArqTmp->CLVL,cItIni,cItFim,cCCIni,cCCFim,;
							cArqTmp->CONTA,cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos)
				EndIf                        
				
				If nDivide > 1
					For nCont := 1 To Len(aSldRecDes)
						aSldRecDes[nCont] := Round(NoRound((aSldRecDes[nCont]/nDivide),3),2)
					Next nCont
				EndIf					
						
				nSldRDAtuD	:=	aSldRecDes[4] 
				nSldRDAtuC	:=	aSldRecDes[5]
				nSldAtuRD	:= nSldRDAtuC - nSldRDAtuD			
                                                
				cArqTmp->SALDOANT 	-= nSldAtuRD
				cArqTmp->SALDOANTDB	-= nSldRDAtuD
				cArqTmp->SALDOANTCR -= nSldRDAtuC 	
				cArqTmp->SALDOATU   -= nSldAtuRD
				cArqTmp->SALDOATUDB -= nSldRDAtuD
				cArqTmp->SALDOATUCR -= nSldRdAtuC			
			EndIf                        			
						
			If !lNImpMov
				Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
			Endif
           
			dbSelectArea(cContaEnt)
			dbSkip()
			nMeter++
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"			
		    		oMeter:Set(nMeter)
		   		EndIf
	   		EndIf
		EndDo	
		
		If ( Select ( "cContaEnt" ) <> 0 )
			dbSelectArea ( "cContaEnt" )
			dbCloseArea ()
		Endif		
	Else
#ENDIF

	 //Se for As/400 ou se nao for Balancete Conta/Item e Balancete Conta/Cl.Valor
	 
	//Chama rotina para refazer os saldos basicos.Foi criado outra rotina porque 
	//nao tenho data inicial nem data final para passar como parametro.
	If !lAtSldBase
		Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cSaldos,,lAtSldBase)
	EndIf	
	  
	If cAlias == 'CT3'
		nOrder1 	:= 2
    	nOrder2		:= 4
		bCond1		:= {||(CTT->CTT_FILIAL == xFilial() .And.	CTT->CTT_CUSTO >= cEntidIni .And.CTT->CTT_CUSTO <= cEntidFim .And. CTT_CLASSE != '1')}
		bCond2		:= {||(CT3->CT3_CUSTO <= cEntidFim)}
		cCadAlias	:= "CTT"                             
		cCodEnt		:= "CUSTO"                                                        
		cCodEntRes	:= "CCRES"
		cCodTpEnt	:= "TIPOCC"
		cDescEntid	:= "DESCCC"
	Elseif cAlias == 'CT4'                                                                
		nOrder1 	:= 2
	    nOrder2		:= 4                                                             
   		bCond1		:= {||(CTD->CTD_FILIAL == xFilial() .And.	CTD->CTD_ITEM >= cEntidIni .And.CTD->CTD_ITEM <= cEntidFim .And. CTD_CLASSE != '1')}
		bCond2		:= {||(CT4->CT4_ITEM <= cEntidFim )}
		cCadAlias	:= "CTD"                             
		cCodEnt		:= "ITEM" 
		cCodEntRes	:= "ITEMRES"
		cCodTpEnt	:= "TIPOITEM"
		cCusIni		:= ""
		cCusFim		:= Replicate("Z",nTamCC)   
		cDescEntid	:= "DESCITEM"	
	ElseIf cAlias == 'CTI'
		nOrder1 	:= 2      
		nOrder2		:= 4
		bCond1		:= {||(CTH->CTH_FILIAL == xFilial() .And.	CTH->CTH_CLVL >= cEntidIni .And.CTH->CTH_CLVL <= cEntidFim .And. CTH_CLASSE != '1')}
		bCond2		:= {||(CTI->CTI_CLVL <= cEntidFim)}	
		cCadAlias	:= "CTH"                             
		cCodEnt		:= "CLVL"   
		cCodEntRes	:= "CLVLRES"
		cCodTpEnt	:= "TIPOCLVL"
		cDescEntid	:= "DESCCLVL"	
		cCusIni		:= ""
		cCusFim		:= Replicate("Z",nTamCC)   
		cItemIni	:= ""
		cItemFim	:= Replicate("Z",nTamItem)   
	Endif

	dbSelectArea(cCadAlias)
	dbSetOrder(nOrder1)

	// Posiciona no primeiro item analitico 
	MsSeek(xFilial()+"2"+cEntidIni,.T.)
	If ValType(oMeter) == "O"
		nMeter	:= 0
		oMeter:SetTotal((cCadAlias)->(RecCount())+CT1->(RecCount()))
		oMeter:Set(0)
	EndIf
	
	While !Eof() .And. Eval(bCond1)
		                                                            
		// Grava entidade analitica
		cEntid 	 := &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)
		cCodRes  := &(cCadAlias+"->"+cCadAlias+"_RES")	
		cTipoEnt := &(cCadAlias+"->"+cCadAlias+"_CLASSE")	                              
		cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC"+cMoeda)	                      
		If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
			cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC01")
		Endif
	        
		// Caso tenha escolhido algum Set Of Book, verifico se a classe de valor pertence a esse set.
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ &(cCadAlias+"->"+cCadAlias+"_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf		           

		//Caso faca filtragem por segmento da entidade gerencial,verifico se esta dentro 
		//da solicitacao feita pelo usuario. 
		If !Empty(cSegmentoG)
			If Empty(cSegIniG) .And. Empty(cSegFimG) .And. !Empty(cFiltSegmG)
				If  !(Substr(cEntid,nPosG,nDigitosG) $ (cFiltSegmG) ) 
					dbSkip()
					Loop	
				EndIf	
			Else
				If 	Substr(cEntid,nPosG,nDigitosG) < Alltrim(cSegIniG) .Or. ;
					Substr(cEntid,nPosG,nDigitosG) > Alltrim(cSegFimG)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf

		dbSelectArea("CT1")
		dbSetOrder(1)
		MsSeek(xFilial() + cContaIni,.T.)
	
		While !Eof() .And. CT1_CONTA <= cContaFim
	
			//Caso faca filtragem por segmento de conta,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(CT1_CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSkip()
						Loop	
					EndIf	
				Else
					If 	Substr(CT1_CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(CT1_CONTA,nPos,nDigitos) > Alltrim(cSegFim)
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf

			If CT1_CLASSE = "1"		// Conta sinteticas nao armazenam saldos
				DbSkip()
				Loop
			Endif
		
			// Caso tenha escolhido algum Set Of Book, verifico se a conta pertence a esse set.				
			If !Empty(aSetOfBook[1])
				If !(aSetOfBook[1] $ CT1->CT1_BOOK)
					dbSkip()
					Loop
				EndIf
			EndIf		           	
	
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif			

			//Calculo dos saldos
			If cAlias == 'CT3'
				aSaldoAnt := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataIni,cMoeda,cSaldos,,;
										lImpAntLP,dDataLP)
				aSaldoAtu := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataFim,cMoeda,cSaldos,,;
										lImpAntLP,dDataLP)
			ElseIf cAlias == 'CT4'	   
				aSaldoAnt	 := SaldTotCT4(cEntid,cEntid,cCusIni,cCusFim,;
								CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
				aSaldoAtu	 := SaldtotCT4(cEntid,cEntid,cCusIni,cCusFim,;
								CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
			ElseIf cAlias == 'CTI'		
				aSaldoAnt := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCusIni,cCusFim,;
								CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
				aSaldoAtu := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCusIni,cCusFim,;
								CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
			Endif

			nSaldoAntD 	:= aSaldoAnt[7]
			nSaldoAntC 	:= aSaldoAnt[8]
			nSldAnt		:= nSaldoAntC - nSaldoAntD
	
			nSaldoAtuD 	:= aSaldoAtu[4]
			nSaldoAtuC 	:= aSaldoAtu[5]          
			nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
			nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
			nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
		    If nDivide > 1
				nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
				nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
			EndIf
			
			nMovimento	:= nSaldoCrd-nSaldoDeb

			If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				dbSkip()
				Loop
			EndIf	

			If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				
				If CtbExDtFim("CT1") 
					//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
					//relatorio for maior, nao ira imprimir a entidade. 
					If !CtbVlDtFim("CT1",dDataIni) 
						dbSelectArea("CT1")
						dbSkip()
						Loop													
					EndIf
				EndIf				
	
				If CtbExDtFim(cCadAlias) 
					If !CtbVlDtFim(cCadAlias,dDataIni) 
						dbSelectArea("CT1")
						dbSkip()
						Loop													
					EndIf			
				EndIf               
			EndIf   		
			
		
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cEntid+CT1->CT1_CONTA)
				dbAppend()
				Replace CONTA 		With CT1->CT1_CONTA
				Replace DESCCTA		With cDesc
 				Replace NORMAL    	With CT1->CT1_NORMAL
 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
				Replace GRUPO		With CT1->CT1_GRUPO
				Replace CTARES      With CT1->CT1_RES
				Replace SUPERIOR    With CT1->CT1_CTASUP
				Replace ESTOUR 		With CT1->CT1_ESTOUR

				If cAlias == 'CT3'
					Replace CUSTO	With cEntid			
					Replace CCRES	With cCodRes
					Replace TIPOCC  With cTipoEnt
					Replace DESCCC	With cDescEnt
				ElseIf cAlias == 'CT4'
					Replace ITEM 	 With cEntid
					Replace ITEMRES  With cCodRes 
					Replace TIPOITEM With cTipoEnt
					Replace DESCITEM With cDescEnt
				ElseIf cAlias == 'CTI'
					Replace CLVL 	 With cEntid			
					Replace CLVLRES  With cCodRes
					Replace TIPOCLVL With cTipoEnt
					Replace DESCCLVL With cDescEnt
				Endif   
			Endif               
		
			If nDivide > 1
				For nCont := 1 To Len(aSaldoAnt)
					aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
				Next nCont
				For nCont := 1 To Len(aSaldoAtu)
					aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
				Next nCont	
			EndIf	
				
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace SALDOANT With aSaldoAnt[6]
			Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
	
			Replace  SALDODEB With nSaldoDeb				// Saldo Debito
			Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
			
		    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
			If lRecDesp0 .And. Subs(cArqTmp->CONTA,1,1) $ cRecDesp		
						
				If cAlias == "CT7"
					aSldRecDes	:= SaldoCT7(cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.)		
				ElseIf cAlias == "CT3" 
					aSldRecDes	:= SaldoCT3(cArqTmp->CONTA,cArqTmp->CUSTO,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.)									
				ElseIf cAlias == "CT4" 
					cCCIni		:= ""
					cCCFim		:= Repl("Z",nTamCC)
					aSldRecDes	:= SaldTotCT4(cArqTmp->ITEM,cArqTmp->ITEM,cCCIni,cCCFim,cArqTmp->CONTA,cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos)																								
				Elseif cAlias == "CTI" 
					cCCIni		:= ""
					cCCFim		:= Repl("Z",nTamCC)
								
					cItIni  	:= ""
					cItFim   	:= Repl("z",nTamItem)
					
					aSldRecDes := SaldTotCTI(cArqTmp->CLVL,cArqTmp->CLVL,cItIni,cItFim,cCCIni,cCCFim,;
							cArqTmp->CONTA,cArqTmp->CONTA,dDtZeraRD,cMoeda,cSaldos)
				EndIf                        
				
				If nDivide > 1
					For nCont := 1 To Len(aSldRecDes)
						aSldRecDes[nCont] := Round(NoRound((aSldRecDes[nCont]/nDivide),3),2)
					Next nCont
				EndIf					
						
				nSldRDAtuD	:=	aSldRecDes[4] 
				nSldRDAtuC	:=	aSldRecDes[5]
				nSldAtuRD	:= nSldRDAtuC - nSldRDAtuD			
                                                
				cArqTmp->SALDOANT 	-= nSldAtuRD
				cArqTmp->SALDOANTDB	-= nSldRDAtuD
				cArqTmp->SALDOANTCR -= nSldRDAtuC 	
				cArqTmp->SALDOATU   -= nSldAtuRD
				cArqTmp->SALDOATUDB -= nSldRDAtuD
				cArqTmp->SALDOATUCR -= nSldRdAtuC			
			EndIf                        
			
			If !lNImpMov
				Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
			Endif
			dbSelectArea("CT1")
			dbSkip()
			nMeter++
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"
				   	oMeter:Set(nMeter)					
				EndIf
			EndIf
		Enddo
	
	    dbSelectArea(cCadAlias)
    	dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"    	
	   			oMeter:Set(nMeter)					    	
	   		EndIf
   		EndIf
	EndDo
	
#IFDEF TOP
	Endif
#ENDIF

RestArea(aSaveArea)

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SldTopEnt ³ Autor ³ Simone Mie Sato       ³ Data ³ 28/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para retornar o movimento numa determinada data.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SldTopEnt - Entidade/Conta								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Array         											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SldTopEnt(cAlias,cEntid,cConta,dDataIni,dDataFim,nMoeda,cTpsald,lImpAntLp,dDataLP)

Local aSaveArea		:= (cAlias)->(GetArea())
Local aSaveAnt		:= GetArea()
Local nDebito		:= 0					// Valor Debito na Data
Local nCredito 		:= 0					// Valor Credito na Data
Local nAtuDeb  		:= 0					// Saldo Atual Devedor
Local nAtuCrd		:= 0					// Saldo Atual Credor
Local nAntDeb		:= 0					// Saldo Anterior Devedor
Local nAntCrd		:= 0					// Saldo Anterior Credor
Local nSaldoAnt		:= 0					// Saldo Anterior (com sinal)
Local nSaldoAtu		:= 0					// Saldo Atual (com sinal)


#IFDEF TOP 
	Local cCond			:= ""
	Local cCondLP		:= ""
	Local cGroup		:= ""  
	Local cTopAnt   	:= ""
	Local cTopMov   	:= ""
	Local cQueryAnt		:= ""                                   
	Local cQueryMov		:= ""
	Local cSelect		:= ""	
	Local ni			:= 0 	
#ENDIF

cTpSald := Iif(Empty(cTpSald),"1",cTpSald)
cMoeda := StrZero(nMoeda,2)

DEFAULT lImpAntLp	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")

#IFDEF TOP 
	If TcSrvType() != "AS/400" 
	
		If cAlias == 'CT3'
			cSelect	:= " ARQ.CT3_CUSTO CUSTO, "		
			cCond	:= " ARQ.CT3_CUSTO = '"+cEntid+"' AND "
			cGroup	:= " CT3_FILIAL,CT3_CUSTO, CT3_CONTA, CT3_MOEDA, CT3_TPSALD"
		ElseIf cAlias == 'CT4'
			cSelect	:= " ARQ.CT4_ITEM ITEM, "		
			cCond	:= " ARQ.CT4_ITEM = '"+cEntid+"' AND "
			cGroup	:= " CT4_FILIAL,CT4_ITEM, CT4_CONTA, CT4_MOEDA, CT4_TPSALD"
		ElseIf cAlias == 'CTI'
			cSelect	:= " ARQ.CTI_CLVL CLVL, "				
			cCond	:= " ARQ.CTI_CLVL = '"+cEntid+"' AND "
			cGroup 	:= " CTI_FILIAL, CTI_CLVL, CTI_CONTA, CTI_MOEDA, CTI_TPSALD"
		EndIf       
		
		If lImpAntLP
			  cCondLP	:= " (ARQ."+cAlias+"_LP <> 'Z'  OR  "
			  cCondLP	+= " (ARQ."+cAlias+"_LP = 'Z' AND ARQ."+cAlias+"_DATA < '"+dtos(dDataLP)+ "')) AND "
		EndIf		
	
//Query para Saldo anterior		
		cTopAnt	  := "cTopAnt"		
		cQueryAnt := "SELECT ARQ."+cAlias+"_FILIAL FILIAL, ARQ."+cAlias+"_CONTA CONTA, ARQ."+cAlias+"_MOEDA MOEDA, ARQ."+cAlias+"_TPSALD TPSALD, "
		cQueryAnt += cSelect
		cQueryAnt += "	SUM("+cAlias+"_DEBITO) DEBITO, SUM("+cAlias+"_CREDIT) CREDITO "
		cQueryAnt += "FROM "+RetSqlName(cAlias) +" ARQ "
		cQueryAnt += "WHERE ARQ."+cAlias+"_FILIAL = '"+ xFilial(cAlias)+" ' AND "
		cQueryAnt += cCond
		cQueryAnt += cCondLP		
		cQueryAnt += "ARQ."+cAlias+"_CONTA = '"+cConta+"' "  
		cQueryAnt += " AND ARQ."+cAlias+"_DATA < '" + DTOS(dDataIni) + "' "
		cQueryAnt += " AND ARQ."+cAlias+"_MOEDA = '" + cMoeda +"' "
		cQueryAnt += " AND ARQ."+cAlias+"_TPSALD = '" + cTpSald +"' "
		cQueryAnt += " AND D_E_L_E_T_ = ' ' " 
		cQueryAnt += " GROUP BY "
		cQueryAnt += cGroup  
		cQueryAnt := ChangeQuery(cQueryAnt)		   
		
		If ( Select ( "cTopAnt" ) <> 0 )
			dbSelectArea ( "cTopAnt" )
			dbCloseArea ()
		Endif

	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryAnt),cTopAnt,.T.,.F.)
 		aStru := (cAlias)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				If Subs(aStru[ni,1],5,6) == "DEBITO"								
					TCSetField(cTopAnt,"DEBITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				ElseIf Subs(aStru[ni,1],5,6) == "CREDIT"								
					TCSetField(cTopAnt,"CREDITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				EndIf
			Endif
		Next ni	  		  	
		
		While !Eof()
			nAntDeb    += (cTopAnt)->DEBITO
			nAntCrd	   += (cTopAnt)->CREDITO
			dbSkip()
		End
		
		If ( Select ( "cTopAnt" ) <> 0 )
			dbSelectArea ( "cTopAnt" )
			dbCloseArea ()
		Endif			

		//Query para Movimento do Periodo solicitado		
		cTopMov:= "cTopMov"		
		cQueryMov := "SELECT ARQ."+cAlias+"_FILIAL FILIAL, ARQ."+cAlias+"_CONTA CONTA, ARQ."+cAlias+"_MOEDA MOEDA, ARQ."+cAlias+"_TPSALD TPSALD, "
		cQueryMov += cSelect
		cQueryMov += "	SUM("+cAlias+"_DEBITO) DEBITO, SUM("+cAlias+"_CREDIT) CREDITO "
		cQueryMov += "FROM "+RetSqlName(cAlias) +" ARQ "
		cQueryMov += "WHERE ARQ."+cAlias+"_FILIAL = '"+ xFilial(cAlias)+" ' AND "
		cQueryMov += cCond
		cQueryMov += cCondLP
		cQueryMov += " ARQ."+cAlias+"_CONTA = '"+cConta+"' "  
		cQueryMov += " AND ARQ."+cAlias+"_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
		cQueryMov += " AND ARQ."+cAlias+"_MOEDA = '" + cMoeda +"' "
		cQueryMov += " AND ARQ."+cAlias+"_TPSALD = '" + cTpSald +"' "
		cQueryMov += " AND D_E_L_E_T_ = ' ' " 
		cQueryMov += " GROUP BY "
		cQueryMov += cGroup  
		cQueryMov := ChangeQuery(cQueryMov)		   
		
		If ( Select ( "cTopMov" ) <> 0 )
			dbSelectArea ( "cTopMov" )
			dbCloseArea ()
		Endif

	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryMov),cTopMov,.T.,.F.)
 		aStru := (cAlias)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				If Subs(aStru[ni,1],5,6) == "DEBITO"								
					TCSetField(cTopMov,"DEBITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				ElseIf Subs(aStru[ni,1],5,6) == "CREDIT"								
					TCSetField(cTopMov,"CREDITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				Endif				
			Endif
		Next ni	  		  	
		
		While !Eof()
			nDebito    += (cTopMov)->DEBITO
			nCredito   += (cTopMov)->CREDITO
			dbSkip()
		End
		
		If ( Select ( "cTopMov" ) <> 0 )
			dbSelectArea ( "cTopMov" )
			dbCloseArea ()
		Endif				
   
		nSaldoAnt	:= (nAntCrd - nAntDeb)
		nAtuDeb		:= (nAntDeb + nDebito)
		nAtuCrd	 	:= (nAntCrd + nCredito)
		nSaldoAtu 	:= (nAtuCrd - nAtuDeb)	
 
	EndIf   
#ENDIF 

(cAlias)->(RestArea(aSaveArea))
RestArea(aSaveAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SldTop2Ent³ Autor ³ Simone Mie Sato       ³ Data ³ 27/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para retornar o movimento numa determinada data.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SldTop2Ent - 2 Entidades   				 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Array         											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SldTop2Ent(cAlias,cHeader,cEntid1,cEntid2,dDataIni,dDataFim,nMoeda,cTpsald,lImpAntLP,dDataLP,aSelFil,aTmpFil)

Local aSaveArea		:= (cAlias)->(GetArea())
Local aSaveAnt		:= GetArea()
Local nDebito		:= 0					// Valor Debito na Data
Local nCredito 		:= 0					// Valor Credito na Data
Local nAtuDeb  		:= 0					// Saldo Atual Devedor
Local nAtuCrd		:= 0					// Saldo Atual Credor
Local nAntDeb		:= 0					// Saldo Anterior Devedor
Local nAntCrd		:= 0					// Saldo Anterior Credor
Local nSaldoAnt		:= 0					// Saldo Anterior (com sinal)
Local nSaldoAtu		:= 0					// Saldo Atual (com sinal)
Local cTmpFil

#IFDEF TOP 
	Local cCond			:= ""
	Local cCondLP		:= ""
	Local cGroup		:= ""  	
	Local cQueryAnt		:= ""                                   
	Local cQueryMov		:= ""	
	Local cSelect		:= ""	
	Local cTopAnt   	:= ""
	Local cTopMov   	:= ""	
	Local nI			:= 0 	
#ENDIF

DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT aSelFil     := {}
DEFAULT aTmpFil     := {}

cTpSald := Iif(Empty(cTpSald),"1",cTpSald)
cMoeda := StrZero(nMoeda,2)

#IFDEF TOP 
	If TcSrvType() != "AS/400" 
	
		If cAlias == 'CTV'
			cSelect	:= " ARQ.CTV_CUSTO CUSTO, CTV_ITEM ITEM, "		
			If cHeader == 'CTT'
				cCond	:= " AND ARQ.CTV_CUSTO = '"+ cEntid1 +"' AND ARQ.CTV_ITEM = '"+cEntid2 +"' "						
			ElseIf cHeader == 'CTD'
				cCond	:= " AND ARQ.CTV_ITEM = '"+ cEntid1 +"' AND  ARQ.CTV_CUSTO = '"+cEntid2 +"' "			
			EndIf
			cGroup	:= " CTV_FILIAL,CTV_CUSTO, CTV_ITEM, CTV_MOEDA, CTV_TPSALD "
		ElseIf cAlias == 'CTW'
			cSelect	:= " ARQ.CTW_CUSTO CUSTO, CTW_CLVL CLVL, "		
			If cHeader == 'CTT'
				cCond	:= " AND ARQ.CTW_CUSTO = '"+ cEntid1 + "' AND ARQ.CTW_CLVL = '"+cEntid2+"' "			
			ElseIf cHeader == 'CTH'
				cCond	:= " AND ARQ.CTW_CLVL = '"+ cEntid1 + "' AND ARQ.CTW_CUSTO = '"+cEntid2+"' "						
			EndIf
			cGroup	:= " CTW_FILIAL,CTW_CUSTO, CTW_CLVL, CTW_MOEDA, CTW_TPSALD"
		ElseIf cAlias == 'CTX'
			cSelect	:= " ARQ.CTX_ITEM ITEM, CTX_CLVL CLVL, "				
			If cHeader == 'CTD'
				cCond	:= " AND ARQ.CTX_ITEM = '"+cEntid1+"' AND ARQ.CTX_CLVL = '"+cEntid2+"' "						
			ElseIf cHeader == 'CTH'
				cCond	:= " AND ARQ.CTX_CLVL = '"+cEntid1+"' AND ARQ.CTX_ITEM = '"+cEntid2+"' "									
			EndIf
			cGroup 	:= " CTX_FILIAL, CTX_ITEM, CTX_CLVL, CTX_MOEDA, CTX_TPSALD"
		EndIf
		
		If lImpAntLP
			  cCondLP	:= " AND (ARQ."+cAlias+"_LP <> 'Z'  OR  "
			  cCondLP	+= " (ARQ."+cAlias+"_LP = 'Z' AND ARQ."+cAlias+"_DATA < '"+dtos(dDataLP)+ "')) "
		EndIf		
		
	
//Query para Saldo anterior		
		cTopAnt	  := "cTopAnt"		
		cQueryAnt := "SELECT ARQ."+cAlias+"_FILIAL FILIAL,  ARQ."+cAlias+"_MOEDA MOEDA, ARQ."+cAlias+"_TPSALD TPSALD, "
		cQueryAnt += cSelect
		cQueryAnt += "	SUM("+cAlias+"_DEBITO) DEBITO, SUM("+cAlias+"_CREDIT) CREDITO "
		cQueryAnt += "FROM "+RetSqlName(cAlias) +" ARQ "
		If Empty(aSelFil)
		cQueryAnt += "WHERE ARQ."+cAlias+"_FILIAL = '"+ xFilial(cAlias)+"' "
		Else
			cQueryAnt += "WHERE ARQ."+cAlias+"_FILIAL " + GetRngFil( aSelFil, cAlias, .T., @cTmpFil)
			aAdd(aTmpFil, cTmpFil)
		Endif
		cQueryAnt += cCondLP						
		cQueryAnt += cCond
		cQueryAnt += " AND ARQ."+cAlias+"_DATA < '" + DTOS(dDataIni) + "' "
		cQueryAnt += " AND ARQ."+cAlias+"_MOEDA = '" + cMoeda +"' "
		cQueryAnt += " AND ARQ."+cAlias+"_TPSALD = '" + cTpSald +"' "
		cQueryAnt += " AND D_E_L_E_T_ = ' ' " 
		cQueryAnt += " GROUP BY "
		cQueryAnt += cGroup  
		cQueryAnt := ChangeQuery(cQueryAnt)		   
		
		If ( Select ( "cTopAnt" ) <> 0 )
			dbSelectArea ( "cTopAnt" )
			dbCloseArea ()
		Endif

	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryAnt),cTopAnt,.T.,.F.)
 		aStru := (cAlias)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				If Subs(aStru[ni,1],5,6) == "DEBITO"								
					TCSetField(cTopAnt,"DEBITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				ElseIf Subs(aStru[ni,1],5,6) == "CREDIT"								
					TCSetField(cTopAnt,"CREDITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				EndIf
			Endif
		Next ni	  		  	
		
		While !Eof()
			nAntDeb    += (cTopAnt)->DEBITO
			nAntCrd	   += (cTopAnt)->CREDITO
			dbSkip()
		End
		
		If ( Select ( "cTopAnt" ) <> 0 )
			dbSelectArea ( "cTopAnt" )
			dbCloseArea ()
			CtbTmpErase(cTmpFil)
		Endif			

		//Query para Movimento do Periodo solicitado		
		cTopMov:= "cTopMov"		
		cQueryMov := "SELECT ARQ."+cAlias+"_FILIAL FILIAL, ARQ."+cAlias+"_MOEDA MOEDA, ARQ."+cAlias+"_TPSALD TPSALD, "
		cQueryMov += cSelect
		cQueryMov += "	SUM("+cAlias+"_DEBITO) DEBITO, SUM("+cAlias+"_CREDIT) CREDITO "
		cQueryMov += "FROM "+RetSqlName(cAlias) +" ARQ "
		If Empty(aSelFil)
		cQueryMov += "WHERE ARQ."+cAlias+"_FILIAL = '"+ xFilial(cAlias)+" '"
		Else
			cQueryMov += "WHERE ARQ."+cAlias+"_FILIAL " + GetRngFil( aSelFil, cAlias, .T., @cTmpFil)
			aAdd(aTmpFil, cTmpFil)
		Endif
		cQueryMov += cCondLP				
		cQueryMov += cCond         
		cQueryMov += " AND ARQ."+cAlias+"_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
		cQueryMov += " AND ARQ."+cAlias+"_MOEDA = '" + cMoeda +"' "
		cQueryMov += " AND ARQ."+cAlias+"_TPSALD = '" + cTpSald +"' "
		cQueryMov += " AND D_E_L_E_T_ = ' ' " 
		cQueryMov += " GROUP BY "
		cQueryMov += cGroup  
		cQueryMov := ChangeQuery(cQueryMov)		   
		
		If ( Select ( "cTopMov" ) <> 0 )
			dbSelectArea ( "cTopMov" )
			dbCloseArea ()
		Endif

	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryMov),cTopMov,.T.,.F.)
 		aStru := (cAlias)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				If Subs(aStru[ni,1],5,6) == "DEBITO"								
					TCSetField(cTopMov,"DEBITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				ElseIf Subs(aStru[ni,1],5,6) == "CREDIT"								
					TCSetField(cTopMov,"CREDITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				Endif				
			Endif
		Next ni	  		  	
		
		While !Eof()
			nDebito    += (cTopMov)->DEBITO
			nCredito   += (cTopMov)->CREDITO
			dbSkip()
		End
		
		If ( Select ( "cTopMov" ) <> 0 )
			dbSelectArea ( "cTopMov" )
			dbCloseArea ()
			CtbTmpErase(cTmpFil)
		Endif				
   
		nSaldoAnt	:= (nAntCrd - nAntDeb)
		nAtuDeb		:= (nAntDeb + nDebito)
		nAtuCrd	 	:= (nAntCrd + nCredito)
		nSaldoAtu 	:= (nAtuCrd - nAtuDeb)	
 
	EndIf   
#ENDIF 

(cAlias)->(RestArea(aSaveArea))
RestArea(aSaveAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SaldoCTU  ³ Autor ³ Simone Mie Sato       ³ Data ³ 03.12.01 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Saldo Totalizador por Entidade.                             			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SaldoCTU(cIdent,cCodigo,dData,cMoeda,cTpSald)                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Identificador                                     		    ³±±
±±³          ³ ExpC2 = Codigo da Entidade totalizadora                   		    ³±±
±±³          ³ ExpD1 = Data                                              		    ³±±
±±³          ³ ExpC3 = Moeda                                             		    ³±±
±±³          ³ ExpC4 = Tipo de Saldo                                     		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SaldoCTU(cIdent,cCodigo,dData,cMoeda,cTpSald,cRotina,lImpAntLP,dDataLP,cFilEsp)

Local aSaveArea	:= CTU->(GetArea())
Local aSaveAnt	:= GetArea()
Local lNaoAchei	:= .F.
Local nDebito	:= 0					// Valor Debito na Data
Local nCredito 	:= 0					// Valor Credito na Data
Local nAtuDeb  	:= 0					// Saldo Atual Devedor
Local nAtuCrd	:= 0					// Saldo Atual Credor
Local nAntDeb	:= 0					// Saldo Anterior Devedor
Local nAntCrd	:= 0					// Saldo Anterior Credor
Local nSaldoAnt	:= 0					// Saldo Anterior (com sinal)
Local nSaldoAtu	:= 0					// Saldo Atual (com sinal)
Local bCondicao	:= {||.F.}
Local cChaveLP	:= ""
Local bCondLP	:= {||.F.}

cTpSald		:= Iif(Empty(cTpSald),"1",cTpSald)                   
dDataLp		:= Iif(dDataLP==Nil,CTOD("  /  /  "),dDataLP)              
cRotina		:= Iif(cRotina==Nil,"",cRotina)
lImpAntLP	:= Iif(lImpAntLP==Nil,.F.,lImpAntLP)

dbSelectArea("CTU")
dbSetOrder(1)
If cFilEsp == Nil
	MsSeek(xFilial()+cIdent+cMoeda+cTpSald+cCodigo+Dtos(dData),.T.)
	bCondicao := { || (	CTU->CTU_FILIAL == xFilial("CTU") .And.;
								CTU->CTU_IDENT == cIdent .And.;
								CTU->CTU_CODIGO == cCodigo .And.;
								CTU->CTU_MOEDA == cMoeda .And.;
								CTU->CTU_TPSALD == cTpSald .And.CTU->CTU_DATA <= dData) }	
	cChaveLP	:=  (xFilial("CTU")+"Z"+cIdent+cMoeda+cTpsald+cCodigo)														
	bCondLP	:= 	{ || (	CTU->CTU_FILIAL == xFilial("CTU") .And.;
								CTU->CTU_IDENT == cIdent .And.;
								CTU->CTU_CODIGO == cCodigo .And.;
								CTU->CTU_MOEDA == cMoeda .And.;
								CTU->CTU_TPSALD == cTpSald .And.;
								CTU->CTU_LP == "Z" .And.;
								dDataLp <= dData) }	
Else                                                                
	MsSeek(cFilEsp+cIdent+cMoeda+cTpSald+cCodigo+Dtos(dData),.T.)
	bCondicao := { || (	CTU->CTU_FILIAL == cFilEsp .And.;
								CTU->CTU_IDENT == cIdent .And.;
								CTU->CTU_CODIGO == cCodigo .And.;
								CTU->CTU_MOEDA == cMoeda .And.;
								CTU->CTU_TPSALD == cTpSald .And.CTU->CTU_DATA <= dData) }	
	cChaveLP	:=  (cFilEsp+"Z"+cIdent+cMoeda+cTpsald+cCodigo)														
	bCondLP	:= 	{ || (	CTU->CTU_FILIAL == cFilEsp .And.;
								CTU->CTU_IDENT == cIdent .And.;
								CTU->CTU_CODIGO == cCodigo .And.;
								CTU->CTU_MOEDA == cMoeda .And.;
								CTU->CTU_TPSALD == cTpSald .And.;
								CTU->CTU_LP == "Z" .And.;
								dDataLp <= dData) }	
Endif

If ! Eval(bCondicao)
	dbSkip(-1)
	lNaoAchei := .T.
Else	//Verificar se existe algum registro de zeramento na mesma data 
	dbSkip()
	If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
		dbSkip(-1)
	EndIf	
EndIf

If Eval(bCondicao)
	// Movimentacoes na data
	If CTU->CTU_DATA == dData
		nDebito		:= CTU->CTU_DEBITO
		nCredito	:= CTU->CTU_CREDITO
	Endif	
	nAtuDeb		:= CTU->CTU_ATUDEB
	nAtuCrd  	:= CTU->CTU_ATUCRD
	If lNaoAchei
		// Neste caso, como a data nao foi encontrada, considera-se como saldo anterior
		// o saldo atual do registro anterior! -> dbskip(-1)
		nAntDeb  := CTU->CTU_ATUDEB
		nAntCrd  := CTU->CTU_ATUCRD
	Else		
		nAntDeb  := CTU->CTU_ANTDEB
		nAntCrd  := CTU->CTU_ANTCRD
	Endif
	nSaldoAtu:= nAtuCrd - nAtuDeb
	nSaldoAnt:= nAntCrd - nAntDeb
EndIf

//Se considera saldo anterior a apurcao de lucros/perdas
If lImpAntLP
	dbSelectArea("CTU")
	dbSetOrder(4)
	If MsSeek(cChaveLP)				
		aSldLP	:= CtbSldLP("CTU",dDataLP,bCondLP,dData)		
		nAtuDeb	-= aSldLP[1]
		nAtuCrd	-= aSldLP[2]		
		nSaldoAtu := nAtuCrd - nAtuDeb
//		If lNaoAchei
			nAntDeb	-= aSldLP[1]
			nAntCrd -= aSldLP[2]    
			nSaldoAnt	:= nAntCrd - nAntDeb
//		EndIf
	EndIf
EndIf

CTU->(RestArea(aSaveArea))
RestArea(aSaveAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtEntComp ³ Autor ³ Simone Mie Sato		                  ³ Data ³ 03.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Entidade1/Entidade2					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             					³±±
±±³          ³ oText 	  = Controle da regua                             					³±±
±±³          ³ oDlg  	  = Janela                                        					³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                					³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 					³±±
±±³          ³ dDataFinal = Data Final de processamento                   					³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       					³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         					³±±
±±³          ³ cMoeda     = Moeda		                                  					³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            					³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              					³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          					³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  					³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    					³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            					³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   					³±±
±±³          ³ cAlias     = Alias para regua       	                    					³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado   					³±±
±±³          ³ lCusto     = Considera Centro de Custo?                  					³±±
±±³          ³ lItem      = Considera Item Contabil?                    					³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                  					³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico					³±±
±±³          ³ lAtSldCmp  = Indica se deve chamar rot atua. saldo composto					³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            					³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              					³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)           					³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)				  				³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?							³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas										³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)								³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario					³±±
±±³          ³ cFiltroEnt = Entidade Gerencial que servira de filtro dentro de outra		³±±
±±³          ³              Entidade Gerencial. Ex.: Centro de Custo sendo filtrado por		³±±
±±³          ³              Item Contabil (CTH)												³±±
±±³          ³ cCodFilEnt = Codigo da Entidade Gerencial utilizada como filtro             	³±±
±±³          ³ cFilUsu    = Filtro informado pelo usuario					              	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                       
Function CtEntComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClvl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,;
				cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,cFilUsu,aSelFil,lTodasFil,aTmpFil)
				         
Local aSaveArea 	:= GetArea()
Local cMascara1 	:= ""
Local cMascara2		:= ""
Local nPos			:= 0
Local nDigitos		:= 0
Local cEntid1		:= ""	//Codigo da Entidade Principal
Local cEntid2   	:= "" 	//Codigo da Entidade do Corpo do Relatorio              
local nSaldoAnt 	:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAtu 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nSldAnt		:= 0
Local nSldAtu		:= 0
Local nRegTmp   	:= 0
Local nMovimento	:= 0 
Local nOrder		:= 0
Local cChave		:= ""
Local bCond1		:= {||.F.}
Local bCond2		:= {||.F.}
Local cCadAlias1	:= ""	//Alias do Cadastro da Entidade Principal
Local cCadAlias2	:= ""	//Alias do Cadastro da Entidade que sera impressa no corpo.
Local cCodEnt1		:= ""	//Codigo da Entidade Principal
Local cCodEnt2		:= ""	//Codigo da Entidade que sera impressa no corpo do relat.
Local cDesc1		:= ""
Local cDesc2		:= ""
Local cDescEnt		:= ""
Local cDescEnt1		:= ""	//Descricao da Entidade Principal                           
Local cDescEnt2		:= ""	//Descricao da Entidade que sera impressa no corpo.                          
Local cCodSup1		:= ""	//Cod.Superior da Entidade Principal
Local cCodSup2		:= ""	//Cod.Superior da Entidade que sera impressa no corpo.
Local nRecno1		:= 0
Local nRecno2		:= 0
Local nCont			:= 0 
Local nTamDesc1		:= ""
Local nTamDesc2		:= ""
Local nTotal		:= 0 
Local cOrigem		:= ""
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local dMinData		:= Ctod("")
Local aAtSldCmp		:= Array(6)		// Array com range para atualizacao de saldos compostos
Local nMeter		:= 0
Local cTmpFilAux
#IFDEF TOP
	Local nMin			:= 0	
	Local nMax			:= 0
#ENDIF

Local cCampUSU		:= ""
Local aStrSTRU
Local nStruLen
Local nStr
                             
DEFAULT cFilUsu	:= ""
DEFAULT aSelFil	 := {}
DEFAULT lTodasFil:= .F.
DEFAULT aTmpFil	 := {}

lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

If !lAtSldBase	//Se os saldos nao foram atualizados na dig. lancamentos 
					//Chama rotina de atualizacao de saldos basicos					
	dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
EndIf	


Do Case
Case cAlias == 'CTV'     
	cOrigem		:= 'CT4'	
	If cHeader == 'CTT'		//Se for C.Custo/Item
		nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'ITEM'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"
		cFilEnt1 	:=	Iif(Empty(xFilial("CTT")),"C","E")		
		cFilEnt2 	:=	Iif(Empty(xFilial("CTD")),"C","E")				
	ElseIf cHeader == 'CTD' 	//Se for Item/C.Custo                              	
		nOrder 		:= 1	
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'ITEM' 
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'ITSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item	
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))	
		cDescEnt	:= "DESCITEM"
		cFilEnt1 	:=	Iif(Empty(xFilial("CTD")),"C","E")				
		cFilEnt2 	:=	Iif(Empty(xFilial("CTT")),"C","E")		
	EndIf	

	//Verificar se tem algum saldo a ser atualizado do periodo das entidades
	Ct360Data(	cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,;
				cMoeda,,, dDataFim, cEntidIni1, cEntidFim1, cEntidIni2, cEntidFim2,,,cFilAnt,,aSelFil,lTodasFil)
				
	aAtSldCmp[1] := cEntidIni1
	aAtSldCmp[2] := cEntidFim1
	aAtSldCmp[3] := cEntidIni2
	aAtSldCmp[4] := cEntidFim2

Case cAlias == 'CTW'	
	cOrigem		:= 'CTI'	
	If cHeader == 'CTH'//Se for Cl.Valor/C.Custo
		nOrder 		:= 1      
		cCadAlias1	:= 'CTH'	
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'CLVL'  
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'CLSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Classe de Valor
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
		cFilEnt1 	:=	Iif(Empty(xFilial("CTH")),"C","E")				
		cFilEnt2 	:=	Iif(Empty(xFilial("CTT")),"C","E")				
	ElseIf cHeader == 'CTT'//Se for C.Custo/Cl.Valor
		nOrder 		:= 2      
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTH'			
		cCodEnt1	:= 'CUSTO'  
		cCodEnt2	:= 'CLVL'
		cCodSup1  	:= 'CCSUP'
		cCodSup2	:= 'CLSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[8]	//Mascara da Classe de Valor	
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"		
		cFilEnt1 	:=	Iif(Empty(xFilial("CTT")),"C","E")				
		cFilEnt2 	:=	Iif(Empty(xFilial("CTH")),"C","E")				
	EndIf

	//Verificar se tem algum saldo a ser atualizado do periodo das entidades
	Ct360Data(	cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,;
				cMoeda,,, dDataFim, cEntidIni1, cEntidFim1,,, cEntidIni2, cEntidFim2,cFilAnt,,aSelFil,lTodasFil)

	aAtSldCmp[1] := cEntidIni1
	aAtSldCmp[2] := cEntidFim1
	aAtSldCmp[5] := cEntidIni2
	aAtSldCmp[6] := cEntidFim2
Case cAlias == 'CTX'   
	cOrigem		:= 'CTI'	 
	If cHeader == 'CTH'//Se for Cl.Valor/Item
		nOrder 		:= 2      
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
		cFilEnt1 	:=	Iif(Empty(xFilial("CTH")),"C","E")				
		cFilEnt2 	:=	Iif(Empty(xFilial("CTD")),"C","E")		
	ElseIf cHeader == 'CTD'//Se for Item/Cl.Valor
		nOrder		:= 1
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTH'
		cCodEnt1	:=	'ITEM'
		cCodEnt2	:=	'CLVL'
		cCodSup1  	:=	'ITSUP'
		cCodSup2	:=	'CLSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item Contab.
		cMascara2	:= aSetOfBook[8]	//Mascara da Cl.Valor
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))				
		cDescEnt	:= "DESCITEM"		
		cFilEnt1 	:=	Iif(Empty(xFilial("CTD")),"C","E")				
		cFilEnt2 	:=	Iif(Empty(xFilial("CTH")),"C","E")				
	EndIf

	//Verificar se tem algum saldo a ser atualizado do periodo das entidades
	Ct360Data(	cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,;
				cMoeda,,, dDataFim,,, cEntidIni1, cEntidFim1, cEntidIni2, cEntidFim2,;
				cFilAnt,,aSelFil,lTodasFil)

	aAtSldCmp[3] := cEntidIni1
	aAtSldCmp[4] := cEntidFim1
	aAtSldCmp[5] := cEntidIni2
	aAtSldCmp[6] := cEntidFim2
EndCase

cChave 		:= xFilial(cAlias)+cMoeda+cSaldos+cEntidIni1+cEntidIni2+dtos(dDataIni)
bCond1		:= {||&(cCadAlias1+"->"+cCadAlias1+"_FILIAL") == xFilial(cCadAlias1) .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) >= cEntidIni1 .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) <= cEntidFim1 }
bCond2		:= {||&(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial(cCadAlias2) .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) >= cEntidIni2 .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) <= cEntidFim2 }
If ValType(oMeter) == "O"
	oMeter:SetTotal((cAlias)->(RecCount()))
	oMeter:Set(0)
EndIf

//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
//tabelas de saldos compostos.

If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
	oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,dDataFim,aAtSldCmp,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
	oProcess:Activate()	
Else		//Se nao atualiza os saldos compostos, somente da mensagem
	If !Empty(dMinData)
		MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
										//atraves da rotina de saldos compostos	
		Return
	EndIf    
EndIf

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara2)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara2 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

#IFDEF TOP                                              
	If TcSrvType() != "AS/400" .And. cAlias $ 'CTV/CTW/CTX'

		////////////////////////////////////////////////////////////
		//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
		////////////////////////////////////////////////////////////
		cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
		If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
			aStrSTRU := (cCadAlias2)->(dbStruct())	//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
			nStruLen := Len(aStrSTRU)						
			For nStr := 1 to nStruLen						//// LE A ESTRUTURA DA TABELA 
				cCampUSU += aStrSTRU[nStr][1]+","		//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
			Next                         
		Endif
		////////////////////////////////////////////////////////////
		
		Do Case	
		Case cAlias == "CTV"   			//C.Custo x Item
			If cHeader == "CTT"
				cSelect		:= "ARQ.CTV_CUSTO ENTID1, ARQ.CTV_ITEM ENTID2, "
				cSelect		+= "CAD1.CTT_RES ENTRES1, CAD1.CTT_BOOK ENTBOOK1, "
				cSelect		+= "CAD1.CTT_CCSUP ENTSUP1, CAD1.CTT_CLASSE ENTCLASSE1, "
				If CtbExDtFim("CTT") 
					cSelect	+= "CAD1.CTT_DTEXSF CTTDTEXSF, "				
				EndIf
				cSelect		+= "CAD1.CTT_DESC" + cMoeda+ " DESCENT1, "   
				cSelect		+= "CAD2.CTD_RES ENTRES2, CAD2.CTD_BOOK ENTBOOK2, CAD2.CTD_ITSUP ENTSUP2, "
				If CtbExDtFim("CTD") 
					cSelect	+= "CAD2.CTD_DTEXSF CTDDTEXSF, "				
				EndIf
				cSelect		+= "CAD2.CTD_CLASSE ENTCLASSE2, CAD2.CTD_DESC"+cMoeda+" DESCENT2 "		  				
				cCondEnt1	:= " AND ARQ.CTV_CUSTO BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTV_CUSTO = CAD1.CTT_CUSTO  "
                cCondEnt2	:= " ARQ.CTV_ITEM BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTD_CLASSE = '2' AND "
				cCondEnt2	+= " (ARQ.CTV_ITEM = CAD2.CTD_ITEM "
				cOrderBy	:= " ARQ.CTV_CUSTO, ARQ.CTV_ITEM"    			
			ElseIf cHeader == "CTD"
				cSelect		:= "ARQ.CTV_ITEM ENTID1, ARQ.CTV_CUSTO ENTID2, "
				cSelect		+= "CAD1.CTD_RES ENTRES1, CAD1.CTD_BOOK ENTBOOK1, CAD1.CTD_ITSUP ENTSUP1, "
				If CtbExDtFim("CTD") 
					cSelect	+= "CAD1.CTD_DTEXSF CTDDTEXSF, "				
				EndIf				
				cSelect		+= "CAD1.CTD_CLASSE ENTCLASSE1, CAD1.CTD_DESC"+cMoeda+" DESCENT1, "		   
				cSelect		+= "CAD2.CTT_RES ENTRES2, CAD2.CTT_BOOK ENTBOOK2, "				
				cSelect		+= "CAD2.CTT_CCSUP ENTSUP2, CAD2.CTT_CLASSE ENTCLASSE2, "
				If CtbExDtFim("CTT") 
					cSelect	+= "CAD2.CTT_DTEXSF CTTDTEXSF, "				
				EndIf				
				cSelect		+= "CAD2.CTT_DESC" + cMoeda+ " DESCENT2 "   								
                cCondEnt1	:= " AND ARQ.CTV_ITEM BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTV_ITEM = CAD1.CTD_ITEM "
				cCondEnt2	:= " ARQ.CTV_CUSTO BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTT_CLASSE = '2' AND "								
				cCondEnt2	+= " (ARQ.CTV_CUSTO = CAD2.CTT_CUSTO  "			
				cOrderBy	:= " ARQ.CTV_ITEM, ARQ.CTV_CUSTO"    						
			EndIf
		Case cAlias == "CTW"	//Cl.Valor x C.custo
			If cHeader == "CTT"
				cSelect		:= "ARQ.CTW_CUSTO ENTID1, ARQ.CTW_CLVL ENTID2, "
				cSelect		+= "CAD1.CTT_RES ENTRES1, CAD1.CTT_BOOK ENTBOOK1, "
				cSelect		+= "CAD1.CTT_CCSUP ENTSUP1, CAD1.CTT_CLASSE ENTCLASSE1, "
				If CtbExDtFim("CTT") 
					cSelect	+= "CAD1.CTT_DTEXSF CTTDTEXSF, "				
				EndIf				
				cSelect		+= "CAD1.CTT_DESC" + cMoeda+ " DESCENT1, "   
				cSelect		+= "CAD2.CTH_RES ENTRES2, CAD2.CTH_BOOK ENTBOOK2, CAD2.CTH_CLSUP ENTSUP2, "
				If CtbExDtFim("CTH") 
					cSelect	+= "CAD2.CTH_DTEXSF CTHDTEXSF, "				
				EndIf
				cSelect		+= "CAD2.CTH_CLASSE ENTCLASSE2, CAD2.CTH_DESC"+cMoeda+" DESCENT2 "		  				
				cCondEnt1	:= " AND ARQ.CTW_CUSTO BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTW_CUSTO = CAD1.CTT_CUSTO  "
                cCondEnt2	:= " ARQ.CTW_CLVL BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTH_CLASSE = '2' AND "
				cCondEnt2	+= " (ARQ.CTW_CLVL = CAD2.CTH_CLVL "
				cOrderBy	:= " ARQ.CTW_CUSTO, ARQ.CTW_CLVL"    			
			ElseIf cHeader == "CTH"
				cSelect		:= "ARQ.CTW_CLVL ENTID1, ARQ.CTW_CUSTO ENTID2, "
				cSelect		+= "CAD1.CTH_RES ENTRES1, CAD1.CTH_BOOK ENTBOOK1, CAD1.CTH_CLSUP ENTSUP1, "
				If CtbExDtFim("CTH") 
					cSelect	+= "CAD1.CTH_DTEXSF CTHDTEXSF, "				
				EndIf				
				cSelect		+= "CAD1.CTH_CLASSE ENTCLASSE1, CAD1.CTH_DESC"+cMoeda+" DESCENT1, "		  				
				cSelect		+= "CAD2.CTT_RES ENTRES2, CAD2.CTT_BOOK ENTBOOK2, "
				cSelect		+= "CAD2.CTT_CCSUP ENTSUP2, CAD2.CTT_CLASSE ENTCLASSE2, "
				If CtbExDtFim("CTT") 
					cSelect	+= "CAD2.CTT_DTEXSF CTTDTEXSF, "				
				EndIf				
				cSelect		+= "CAD2.CTT_DESC" + cMoeda+ " DESCENT2 "   
				cCondEnt1	:= " AND ARQ.CTW_CLVL BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTW_CLVL = CAD1.CTH_CLVL  "
                cCondEnt2	:= " ARQ.CTW_CUSTO BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTT_CLASSE = '2' AND "
				cCondEnt2	+= " (ARQ.CTW_CUSTO = CAD2.CTT_CUSTO "
				cOrderBy	:= " ARQ.CTW_CLVL, ARQ.CTW_CUSTO"			
			EndIf
		Case cAlias == "CTX"	//Cl.Valor x Item		
			If cHeader == "CTD"
				cSelect		:= "ARQ.CTX_ITEM ENTID1, ARQ.CTX_CLVL ENTID2, "
				cSelect		+= "CAD1.CTD_RES ENTRES1, CAD1.CTD_BOOK ENTBOOK1, "
				cSelect		+= "CAD1.CTD_ITSUP ENTSUP1, CAD1.CTD_CLASSE ENTCLASSE1, "
				If CtbExDtFim("CTD") 
					cSelect	+= "CAD1.CTD_DTEXSF CTDDTEXSF, "				
				EndIf				
				cSelect		+= "CAD1.CTD_DESC" + cMoeda+ " DESCENT1, "   
				cSelect		+= "CAD2.CTH_RES ENTRES2, CAD2.CTH_BOOK ENTBOOK2, CAD2.CTH_CLSUP ENTSUP2, "
				If CtbExDtFim("CTH") 
					cSelect	+= "CAD2.CTH_DTEXSF CTHDTEXSF, "				
				EndIf				
				cSelect		+= "CAD2.CTH_CLASSE ENTCLASSE2, CAD2.CTH_DESC"+cMoeda+" DESCENT2 "		  				
				cCondEnt1	:= " AND ARQ.CTX_ITEM BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTX_ITEM = CAD1.CTD_ITEM "
                cCondEnt2	:= " ARQ.CTX_CLVL BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTH_CLASSE = '2' AND "
				cCondEnt2	+= " (ARQ.CTX_CLVL = CAD2.CTH_CLVL "
				cOrderBy	:= " ARQ.CTX_ITEM, ARQ.CTX_CLVL"    			
			ElseIf cHeader == "CTH"
				cSelect		:= "ARQ.CTX_CLVL ENTID1, ARQ.CTX_ITEM ENTID2, "
				cSelect		+= "CAD1.CTH_RES ENTRES1, CAD1.CTH_BOOK ENTBOOK1, CAD1.CTH_CLSUP ENTSUP1, "
				If CtbExDtFim("CTH") 
					cSelect	+= "CAD1.CTH_DTEXSF CTHDTEXSF, "				
				EndIf				
				cSelect		+= "CAD1.CTH_CLASSE ENTCLASSE1, CAD1.CTH_DESC"+cMoeda+" DESCENT1, "		  				
				cSelect		+= "CAD2.CTD_RES ENTRES2, CAD2.CTD_BOOK ENTBOOK2, "
				cSelect		+= "CAD2.CTD_ITSUP ENTSUP2, CAD2.CTD_CLASSE ENTCLASSE2, "
				If CtbExDtFim("CTD") 
					cSelect	+= "CAD2.CTD_DTEXSF CTDDTEXSF, "				
				EndIf				
				cSelect		+= "CAD2.CTD_DESC" + cMoeda+ " DESCENT2 "   
				cCondEnt1	:= " AND ARQ.CTX_CLVL BETWEEN '" + cEntidIni1+ "' AND '" + cEntidFim1+ "' AND " 
				cCondEnt1	+= " (ARQ.CTX_CLVL = CAD1.CTH_CLVL  "
                cCondEnt2	:= " ARQ.CTX_ITEM BETWEEN '" + cEntidIni2+ "' AND '" + cEntidFim2+ "' AND " 
                cCondEnt2	+= " CAD2.CTD_CLASSE = '2' AND "
				cCondEnt2	+= " (ARQ.CTX_ITEM = CAD2.CTD_ITEM "
				cOrderBy	:= " ARQ.CTX_CLVL, ARQ.CTX_ITEM"			
			EndIf
		EndCase


		If cFilEnt1 == "E"		//Se for Exclusivo
			cCondFil1 := " AND CAD1."+cCadAlias1+"_FILIAL = '"+xFilial(cCadAlias1,&(cAlias+"->"+(cAlias+"_FILIAL")))+"') AND "
		Else                                                  
			cCondFil1 := " ) AND " 
		EndIf			
		
		If cFilEnt2 == "E"		//Se for Exclusivo
			cCondFil2 := " AND CAD2."+cCadAlias2+"_FILIAL = '"+xFilial(cCadAlias2,&(cAlias+"->"+(cAlias+"_FILIAL")))+"') AND "
		Else                                                  
			cCondFil2 := " ) AND " 
		EndIf			

		cCtEntComp	:= "cCtEntComp"   		
	
		cQuery := "SELECT DISTINCT ARQ."+cAlias+"_FILIAL FILIAL, "
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS DO FILTRO DE USUARIO NA QUERY
		cQuery += cSelect
		cQuery += "FROM " + RetSqlName(cAlias)+" ARQ ,"
		cQuery += " " + RetSqlName(cCadAlias1)+" CAD1 ,"
		cQuery += " " + RetSqlName(cCadAlias2)+" CAD2 "
		If Empty(aSelFil)
		cQuery += "WHERE ARQ."+cAlias+"_FILIAL = '" + xFilial(cAlias)+"' "
		Else
			cQuery += "WHERE ARQ."+cAlias+"_FILIAL " + GetRngFil( aSelFil, cAlias, .T., @cTmpFilAux )
			aAdd(aTmpFil, cTmpFilAux)
		Endif
		cQuery += " AND ARQ."+cAlias+"_MOEDA ='"+cMoeda+"' " 
		cQuery += " AND ARQ."+cAlias+"_TPSALD = '"+cSaldos+"' "
		cQuery += cCondEnt1		
		cQuery += cCondFil1
		cQuery += cCondEnt2		
		cQuery += cCondFil2
		cQuery += "ARQ.D_E_L_E_T_ = ' ' "				
		cQuery += "AND CAD1.D_E_L_E_T_ = ' '" 
		cQuery += "AND CAD2.D_E_L_E_T_ = ' '" 				
		cQuery += "ORDER BY "
		cQuery += cOrderBy		
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cCtEntComp" ) <> 0 )
			dbSelectArea ( "cCtEntComp" )
			dbCloseArea ()
		Endif                                                               
		
	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCtEntComp,.T.,.F.)
	  	
	  	
		If cAlias $ "CTV/CTW"
			If CtbExDtFim("CTT") 
				TCSetField(cCtEntComp,"CTTDTEXSF","D",8,0)	
			EndIf
		EndIf
		If cAlias $ "CTV/CTX"		
			If CtbExDtFim("CTD") 
				TCSetField(cCtEntComp,"CTDDTEXSF","D",8,0)	
			EndIf
		EndIf
		If cAlias $ "CTW/CTX"
			If CtbExDtFim("CTH") 
				TCSetField(cCtEntComp,"CTHDTEXSF","D",8,0)	
			EndIf
		EndIf 
	  	
		aStru := (cAlias)->(dbStruct())		
		
		dbSelectArea(cCtEntComp)
		While !Eof()						
	
			If !Empty(aSetOfBook[1])	
				If !(aSetOfBook[1] $ cCtEntComp->ENTBOOK2)
				 	dbSelectArea(cCtEntComp)
					dbSkip()
					Loop
				EndIf
			Endif                 
			
			//Caso faca filtragem por segmento de item,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(cCtEntComp->ENTID2,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSelectArea(cCtEntComp)
						dbSkip()
						Loop
					EndIf	
				Else
 					If Substr(cCtEntComp->ENTID2,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(cCtEntComp->ENTID2,nPos,nDigitos) > Alltrim(cSegFim)
						dbSelectArea(cCtEntComp)						
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	

			// Tratando Filtro de Usuario
			If ! Empty( cFILUSU )
				If ! ( &("cCtEntComp->("+cFILUSU+")") )	//	Se nao atende o filtro do usuario
					dbSkip()
					Loop
				EndIf
			EndIf


			//Para calculo do saldo anterior em TopConnect, foi criada uma nova funcao
			//devido a criacao das querys.				        
			aSaldo	:= 	SldTop2Ent(cAlias,cHeader,cCtEntComp->ENTID1,cCtEntComp->ENTID2,;
						dDataIni,dDataFim,Val(cMoeda),cSaldos,lImpAntLP,dDataLP,aSelFil,aTmpFil)
						
			nSaldoAntD 	:= aSaldo[7]
			nSaldoAntC 	:= aSaldo[8]               
			nSldAnt		:= nSaldoAntC - nSaldoAntD
	
			nSaldoAtuD 	:= aSaldo[4]
			nSaldoAtuC 	:= aSaldo[5]             
			nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
			nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
			nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC
		    If nDivide > 1
				nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
				nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
			EndIf
			
			nMovimento	:= nSaldoCrd-nSaldoDeb
			
			If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				dbSkip()
				Loop
			EndIf		          
			
			If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				
				If CtbExDtFim(cCadAlias1) 
		 			If !Empty(cCtEntComp->&((cCadAlias1)+"DTEXSF")) .And. (dtos(dDataIni) > DTOS(cCtEntComp->&((cCadAlias1)+"DTEXSF")))
						dbSelectArea(cCtEntComp)
						dbSkip()
						Loop													
					EndIf			
				EndIf               
				
				If CtbExDtFim(cCadAlias2) 
		 			If !Empty(cCtEntComp->&((cCadAlias2)+"DTEXSF")) .And. (dtos(dDataIni) > DTOS(cCtEntComp->&((cCadAlias2)+"DTEXSF")))
						dbSelectArea(cCtEntComp)
						dbSkip()
						Loop													
					EndIf			
				EndIf               
			EndIf			
			
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cCtEntComp->ENTID1+cCtEntComp->ENTID2)
				dbAppend()
				Do Case
				Case cAlias == 'CTV'      
					If cHeader	== 'CTT'	//Se for Centro de Custo/Item
						Replace CUSTO   	With cCtEntComp->ENTID1
						Replace DESCCC		With cCtEntComp->DESCENT1
						Replace TIPOCC 		With cCtEntComp->ENTCLASSE1
						Replace CCSUP 		With cCtEntComp->ENTSUP1 
						Replace CCRES		With cCtEntComp->ENTRES1 
						Replace ITEM 		With cCtEntComp->ENTID2
						Replace DESCITEM	With cCtEntComp->DESCENT2
						Replace TIPOITEM 	With cCtEntComp->ENTCLASSE2
						Replace ITSUP  		With cCtEntComp->ENTSUP2 
						Replace ITEMRES		With cCtEntComp->ENTRES2 
					ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
						Replace ITEM 		With cCtEntComp->ENTID1
						Replace DESCITEM	With cCtEntComp->DESCENT1
						Replace TIPOITEM 	With cCtEntComp->ENTCLASSE1
						Replace ITSUP  		With cCtEntComp->ENTSUP1 
						Replace ITEMRES		With cCtEntComp->ENTRES1 
						Replace CUSTO   	With cCtEntComp->ENTID2
						Replace DESCCC		With cCtEntComp->DESCENT2
						Replace TIPOCC 		With cCtEntComp->ENTCLASSE2
						Replace CCSUP 		With cCtEntComp->ENTSUP2 
						Replace CCRES		With cCtEntComp->ENTRES2
					EndIf			
				Case cAlias == 'CTW'
					If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
						Replace CLVL    	With cCtEntComp->ENTID1
						Replace DESCCLVL	With cCtEntComp->DESCENT1
						Replace TIPOCLVL 	With cCtEntComp->ENTCLASSE1
						Replace CLSUP    	With cCtEntComp->ENTSUP1 
						Replace CLVLRES		With cCtEntComp->ENTRES1 
						Replace CUSTO   	With cCtEntComp->ENTID2
						Replace DESCCC		With cCtEntComp->DESCENT2
						Replace TIPOCC 		With cCtEntComp->ENTCLASSE2
						Replace CCSUP 		With cCtEntComp->ENTSUP2 
						Replace CCRES		With cCtEntComp->ENTRES2
					ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
						Replace CUSTO   	With cCtEntComp->ENTID1
						Replace DESCCC		With cCtEntComp->DESCENT1
						Replace TIPOCC 		With cCtEntComp->ENTCLASSE1
						Replace CCSUP 		With cCtEntComp->ENTSUP1 
						Replace CCRES		With cCtEntComp->ENTRES1 
						Replace CLVL    	With cCtEntComp->ENTID2
						Replace DESCCLVL	With cCtEntComp->DESCENT2
						Replace TIPOCLVL 	With cCtEntComp->ENTCLASSE2
						Replace CLSUP    	With cCtEntComp->ENTSUP2 
						Replace CLVLRES		With cCtEntComp->ENTRES2
					EndIf
				Case cAlias == 'CTX'                   
					If cHeader == 'CTH'	//Se for Cl.Valor/Item
						Replace CLVL    	With cCtEntComp->ENTID1
						Replace DESCCLVL	With cCtEntComp->DESCENT1
						Replace TIPOCLVL 	With cCtEntComp->ENTCLASSE1
						Replace CLSUP    	With cCtEntComp->ENTSUP1 
						Replace CLVLRES		With cCtEntComp->ENTRES1 
						Replace ITEM		With cCtEntComp->ENTID2
						Replace DESCITEM	With cCtEntComp->DESCENT2
						Replace TIPOITEM 	With cCtEntComp->ENTCLASSE2
						Replace ITSUP  		With cCtEntComp->ENTSUP2 
						Replace ITEMRES		With cCtEntComp->ENTRES2
					ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
						Replace ITEM		With cCtEntComp->ENTID1
						Replace DESCITEM	With cCtEntComp->DESCENT1
						Replace TIPOITEM 	With cCtEntComp->ENTCLASSE1
						Replace ITSUP  		With cCtEntComp->ENTSUP1 
						Replace ITEMRES		With cCtEntComp->ENTRES1 
						Replace CLVL    	With cCtEntComp->ENTID2
						Replace DESCCLVL	With cCtEntComp->DESCENT2
						Replace TIPOCLVL 	With cCtEntComp->ENTCLASSE2
						Replace CLSUP    	With cCtEntComp->ENTSUP2 
						Replace CLVLRES		With cCtEntComp->ENTRES2
					Endif
				EndCase
			EndIf           
		
			If nDivide > 1
				For nCont := 1 To Len(aSaldo)
					aSaldo[nCont] := Round(NoRound((aSaldo[nCont]/nDivide),3),2)
				Next nCont		
			EndIf	
						
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace SALDOANT With aSaldo[6]
			Replace SALDOATU With aSaldo[1]			
			Replace SALDODEB With nSaldoDeb				// Saldo Debito
			Replace SALDOCRD With nSaldoCrd				// Saldo Credito

			If !lNImpMov
				Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
			Endif
           
			dbSelectArea(cCtEntComp)
			dbSkip()
			nMeter++
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"			
    				oMeter:Set(nMeter)
    			EndIf
    		EndIf
		EndDo	
		
		If ( Select ( "cCtEntComp" ) <> 0 )
			dbSelectArea ( "cCtEntComp" )
			dbCloseArea ()
		Endif		
	Else
#ENDIF

	dbSelectarea(cCadAlias1)
	dbSetOrder(1)
	MsSeek(xFilial()+cEntidIni1,.T.)
                                                       
	While !Eof() .And. Eval(bCond1)	
		
		If &(cCadAlias1+"->"+cCadAlias1+"_CLASSE") <> '2'	//Se for sintetico
			dbSkip()
			Loop
		Endif
	
		//Verifico Set of Book da Entidade Principal	
		If !Empty(aSetOfBook[1])	
			If !(aSetOfBook[1] $ &(cCadAlias1+"->"+cCadAlias1+"_BOOK"))
				dbSkip()
				Loop
			EndIf
   		 EndIf
   	 
	    cDescEnt1	:= (cCadAlias1+"->"+cCadAlias1+"_DESC")
		cDesc1 		:= &(cDescEnt1+cMoeda)		
		If Empty(cDesc1)	// Caso nao preencher descricao da moeda selecionada
			cDesc1 	:= &(cDescEnt1+"01")
		Endif
		
		cEntid1		:= &(cCadAlias1+"->"+cCadAlias1+"_"+cCodent1)		
		nRecno1		:= Recno()	
		
		dbSelectArea(cCadAlias2)
		dbSetOrder(1)
	    MsSeek(xFilial()+cEntidIni2,.T.)
	
		While !Eof() .And. Eval(bCond2) 
	
			If &(cCadAlias2+"->"+cCadAlias2+"_CLASSE") <> '2'	//Se for sintetico
				dbSkip()
				Loop
			Endif
		                                
			//Verifico Set of Book da Entidade do Corpo do Relatorio	
			If !Empty(aSetOfBook[1])			
				If !(aSetOfBook[1] $ &(cCadAlias2+"->"+cCadAlias2+"_BOOK"))
					dbSkip()
					Loop
				EndIf
			EndIf

	   		//Caso faca filtragem por segmento de item,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) $ (cFiltSegm) ) 
						dbSkip()
						Loop
					EndIf	
				Else
					If Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) > Alltrim(cSegFim)
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	                                        
			
			cEntid2		:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodent2)	                               
			cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
			cDesc2 		:= &(cDescEnt2+cMoeda)	                 		
			If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada
				cDesc2 	:= &(cDescEnt2+"01")
			Endif
			
			nRecno2		:= Recno()    
	
			// Calculo dos saldos
			aSaldoAnt := SldCmpEnt(cEntid1,cEntid2,dDataIni,cMoeda,cSaldos,nOrder,cHeader,cAlias,cFiltroEnt,,lImpAntLP,dDataLP)
			aSaldoAtu := SldCmpEnt(cEntid1,cEntid2,dDataFim,cMoeda,cSaldos,nOrder,cHeader,cAlias,cFiltroEnt,,lImpAntLP,dDataLP)

		
			nSaldoAntD 	:= aSaldoAnt[7]
			nSaldoAntC 	:= aSaldoAnt[8]
			nSldAnt		:= nSaldoAntC - nSaldoAntD
		
			nSaldoAtuD 	:= aSaldoAtu[4]
			nSaldoAtuC 	:= aSaldoAtu[5]          
			nSldAtu		:= nSaldoAtuC- nSaldoAtuD
		
			nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
			nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC
			
		    If nDivide > 1
				nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
				nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
			EndIf

			nMovimento	:= nSaldoCrd-nSaldoDeb

			If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				dbSelectArea(cCadAlias2)
				dbSkip()
				Loop
			EndIf	
			
			If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
				(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
				
				If CtbExDtFim(cCadAlias1) 
		 			If !Empty((cCadAlias1)->&(cCadAlias1+"_DTEXSF")) .And. (dtos(dDataIni) > DTOS((cCadAlias1)->&(cCadAlias1+"_DTEXSF")))
						dbSelectArea(cCadAlias2)
						dbSkip()
						Loop													
					EndIf			
				EndIf               
				
				If CtbExDtFim(cCadAlias2) 
//		 			If !Empty(cCadAlias2->&((cCadAlias2)+"_DTEXSF")) .And. (dtos(dDataIni) > DTOS(cCadAlias2->&((cCadAlias2)+"_DTEXSF")))
		 			If !Empty((cCadAlias2)->&(cCadAlias2+"_DTEXSF")) .And. (dtos(dDataIni) > DTOS((cCadAlias2)->&(cCadAlias2+"_DTEXSF")))
						dbSelectArea(cCadAlias2)
						dbSkip()
						Loop													
					EndIf			
				EndIf               
			EndIf			
					
			cSeek	:= cEntid1+cEntid2
			
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cSeek)
				dbAppend()   
				Do Case
				Case cAlias == 'CTV'      
					If cHeader	== 'CTT'	//Se for Centro de Custo/Item
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace ITEM 		With cEntid2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES			
					ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
						Replace ITEM 		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CUSTO   	With cEntid2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
					EndIf			
				Case cAlias == 'CTW'
					If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
						Replace CLVL    	With cEntid1
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace CUSTO   	With cEntid2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
					ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
						Replace CLVL    	With cEntid2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					EndIf
				Case cAlias == 'CTX'                   
					If cHeader == 'CTH'	//Se for Cl.Valor/Item
						Replace CLVL    	With cEntid1
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace ITEM		With cEntid2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
					ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
						Replace ITEM		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CLVL    	With cEntid2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					Endif
				EndCase
			EndIf           
		
		    If nDivide > 1
				For nCont := 1 To Len(aSaldoAnt)
					aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
				Next nCont
				
				For nCont := 1 To Len(aSaldoAtu)
					aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
				Next nCont	
			EndIf	
			
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace SALDOANT 	With aSaldoAnt[6]		// Saldo anterior
			Replace SALDOANTDB	With aSaldoAnt[7]		// Saldo anterior debito	
			Replace SALDOANTCR	With aSaldoAnt[8]		// Saldo anterior credito	
			Replace SALDOATU 	With aSaldoAtu[1]		// Saldo Atual           
			Replace SALDOATUDB	With aSaldoatu[4]		// Saldo Atual debito
			Replace SALDOATUCR	With aSaldoAtu[5]		// saldo atual credito
			Replace SALDODEB	With nSaldoDeb				// Saldo Debito
			Replace SALDOCRD	With nSaldoCrd				// Saldo Credito
	    	
			If !lNImpMov
				Replace MOVIMENTO With SALDOCRD-SALDODEB
			Endif
			
			dbSelectArea(cCadAlias2)
			dbGoto(nRecno2)
			dbSkip()
		Enddo 
		dbSelectArea(cCadAlias1)
		dbGoto(nRecno1)
		dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"
    			oMeter:Set(nMeter)		
   			EndIf
   		EndIf
	EndDo
#IfDef TOP
	Endif
#ENDIF
	
// Grava sinteticas
dbSelectArea("cArqTmp")	
dbGoTop()  
If ValType(oMeter) == "O"
	oMeter:SetTotal(("cArqTmp")->(RecCount()))
	oMeter:Set(0)
EndIf

While!Eof()                                 
                                            
	nSaldoAnt	:= SALDOANT
	nSaldoAtu	:= SALDOATU
	nSaldoDeb	:= SALDODEB
	nSaldoCrd	:= SALDOCRD   
	nMovimento	:= MOVIMENTO
	nSaldoAntD	:= SALDOANTDB
	nSaldoAntC	:= SALDOANTCR	
	nSaldoAtuD	:= SALDOATUDB
	nsaldoAtuC	:= SALDOATUCR

	nRegTmp := Recno()  
	
	dbSelectArea(cCadAlias2)
	dbSetOrder(1)      
	If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias2)
	EndIf		
	MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
		
	While !Eof() .And. &(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial()

		cEntid1	 := &("cArqTmp->"+cCodEnt1)
		cDesc1	 := &("cArqTmp->"+cDescEnt)
		cEntSup2 := &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2)
								
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cDesc2		:= &(cDescEnt2+cMoeda)			        
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada
			cDesc2	:= &(cDescEnt2+"01")
		Endif		

		cSeek 		:= cEntid1+cEntSup2   
		
		dbSelectArea(cCadAlias1)
		dbSetOrder(1)
		MsSeek(xFilial(cCadAlias1)+cEntid1,.F.)
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			dbAppend()
			Do Case
			Case cAlias == 'CTV'      
				If cHeader	== 'CTT'	//Se for Centro de Custo/Item
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace ITEM 		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES			
				ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
					Replace ITEM 		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				EndIf			
			Case cAlias == 'CTW'
				If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
					Replace CLVL    	With cEntid1
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
				ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				EndIf
			Case cAlias == 'CTX'                   
				If cHeader == 'CTH'	//Se for Cl.Valor/Item
					Replace CLVL    	With cEntid1 
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace ITEM		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
					Replace ITEM		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				Endif
			EndCase
			
		EndIf    
		
		Replace	 SALDOANT With SALDOANT + nSaldoAnt
		Replace  SALDOANTDB With SALDOANTDB + nSaldoAntD
		Replace  SALDOANTCR	With SALDOANTCR + nSaldoAntC		
		Replace  SALDOATU With SALDOATU + nSaldoAtu
		Replace  SALDOATUDB	With SALDOATUDB	+ nSaldoAtuD
		Replace  SALDOATUCR	With SALDOATUCR + nsaldoAtuC		
		Replace  SALDODEB With SALDODEB + nSaldoDeb
		Replace  SALDOCRD With SALDOCRD + nSaldoCrd
		If !lNImpMov
			Replace MOVIMENTO With MOVIMENTO + nMovimento
		Endif
   		
		dbSelectArea(cCadAlias2)
		If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias2)
			Exit                     						
		EndIf		

		dbSelectArea(cCadAlias2)
		MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"	
   			oMeter:Set(nMeter)
	  	EndIF
	EndIf
EndDo
RestArea(aSaveArea)

Return				

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SldCmpEnt ³ Autor ³ Simone Mie Sato       ³ Data ³ 03.12.01 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Saldo Totalizador de Duas Entidades.                         			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldCmpEnt(Entid1,cEntid2,dData,cMoeda,cTpsald)                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Entidade Principal                      		    ³±±
±±³          ³ ExpC2 = Codigo da Entidade que sera impressa no corpo do relatorio   ³±±
±±³          ³ ExpD1 = Data                                              		    ³±±
±±³          ³ ExpC3 = Moeda                                             		    ³±±
±±³          ³ ExpC4 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpN1 = Ordem                                             		    ³±±
±±³          ³ ExpC4 = Identifica qual sera a Entidade Principal         		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SldCmpEnt(cEntid1,cEntid2,dData,cMoeda,cTpSald,nOrder,cHeader,cAlias,cFiltroEnt,cCodFilEnt,lImpAntLP,dDataLP,cRotina)

Local aSaveArea	:= (cAlias)->(GetArea())
Local aSaveAnt	:= GetArea()
Local lNaoAchei	:= .F.
Local nDebito	:= 0					// Valor Debito na Data
Local nCredito	:= 0					// Valor Credito na Data
Local nAtuDeb 	:= 0					// Saldo Atual Devedor
Local nAtuCrd	:= 0					// Saldo Atual Credor
Local nAntDeb	:= 0					// Saldo Anterior Devedor
Local nAntCrd	:= 0					// Saldo Anterior Credor
Local nSaldoAnt	:= 0					// Saldo Anterior (com sinal)
Local nSaldoAtu	:= 0					// Saldo Atual (com sinal)
Local nOrdemLP	:= 0
Local cCond		:= ""
Local bCondLP	:= {||.F.}
Local cChaveLP	:= ""
Local bCondicao := { ||.F.}

cTpSald 		:= Iif(Empty(cTpSald),"1",cTpSald)
cFiltroEnt		:= Iif(cFiltroEnt == Nil,"",cFiltroEnt)
cCodFilEnt		:= Iif(cCodFilEnt == Nil,"",cCodFilEnt)
DEFAULT cRotina	:= ""
Do Case
Case cAlias == 'CTV' 
	If cHeader == 'CTD'
		bCondicao	:= { || (	CTV->CTV_FILIAL == xFilial("CTV") .And.;
								CTV->CTV_ITEM == cEntid1 .And. CTV->CTV_CUSTO == cEntid2 .And.;
								CTV->CTV_MOEDA == cMoeda .And. ;
								CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_DATA <= dData) }		
	ElseIf cHeader == 'CTT'
		bCondicao	:= { || (	CTV->CTV_FILIAL == xFilial("CTV") .And.;
		 						CTV->CTV_CUSTO == cEntid1 .And. CTV->CTV_ITEM == cEntid2 .And.;
								CTV->CTV_MOEDA == cMoeda .And. ;
								CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_DATA <= dData) }		
	EndIf           
Case cAlias == 'CTW'
	If cHeader == 'CTH'
		bCondicao	:= { || (	CTW->CTW_FILIAL == xFilial("CTW") .And.;
		 						CTW->CTW_CLVL == cEntid1 .And. CTW->CTW_CUSTO == cEntid2 .And.;
								CTW->CTW_MOEDA == cMoeda .And. ;
								CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_DATA <= dData) }		
	ElseIf cHeader == 'CTT'
		bCondicao  	:= { || (	CTW->CTW_FILIAL == xFilial("CTW") .And.;
		 						CTW->CTW_CUSTO == cEntid1 .And. CTW->CTW_CLVL == cEntid2 .And.;
								CTW->CTW_MOEDA == cMoeda .And. ;
								CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_DATA <= dData) }		
	EndIf           
Case cAlias == 'CTX'
	If cHeader == 'CTH'
		bCondicao	:= { || (	CTX->CTX_FILIAL == xFilial("CTX") .And.;
		 						CTX->CTX_CLVL == cEntid1 .And. CTX->CTX_ITEM == cEntid2 .And.;
								CTX->CTX_MOEDA == cMoeda .And. ;
								CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_DATA <= dData) }
		
	ElseIf cHeader == 'CTD'
		bCondicao  	:= { || (	CTX->CTX_FILIAL == xFilial("CTX") .And.;
		 						CTX->CTX_ITEM == cEntid1 .And. CTX->CTX_CLVL == cEntid2 .And.;
								CTX->CTX_MOEDA == cMoeda .And. ;
								CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_DATA <= dData) }
		
	EndIf              
Case cAlias == 'CTY'
	If  cHeader == 'CTT' .And. cFiltroEnt == 'CTD'	  
		bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_CUSTO == cEntid1 .And. CTY->CTY_CLVL == cEntid2 .And.;
		 						CTY->CTY_ITEM == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cEntid2+cCodFilEnt+cEntid1+Dtos(dData)		
	ElseIf cHeader == 'CTT' .And. cFiltroEnt == 'CTH'
		bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_CUSTO == cEntid1 .And. CTY->CTY_ITEM == cEntid2 .And.;
		 						CTY->CTY_CLVL == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cCodFilEnt+cEntid2+cEntid1+Dtos(dData)										
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTT'
		bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_ITEM == cEntid1 .And. CTY->CTY_CLVL == cEntid2 .And.;
		 						CTY->CTY_CUSTO == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cEntid2+cEntid1+cEntid2+Dtos(dData)																		
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTH'
		bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_ITEM == cEntid1 .And. CTY->CTY_CUSTO == cEntid2 .And.;
		 						CTY->CTY_CLVL == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cCodFilEnt+cEntid1+cEntid2+Dtos(dData)																		
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTT'
			bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_CLVL == cEntid1 .And. CTY->CTY_ITEM == cEntid2 .And.;
		 						CTY->CTY_CUSTO == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cEntid1+cEntid2+cCodFilEnt+Dtos(dData)																		
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTD'
		bCondicao	:= { || (	CTY->CTY_FILIAL == xFilial("CTY") .And.;
		 						CTY->CTY_CLVL == cEntid1 .And. CTY->CTY_CUSTO == cEntid2 .And.;
		 						CTY->CTY_ITEM == cCodFilEnt .And. ;
								CTY->CTY_MOEDA == cMoeda .And. ;
								CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_DATA <= dData) }		
		cChave		:= cMoeda+cTpSald+cEntid1+cCodFilEnt+cEntid2+Dtos(dData)																		
	EndIf               			
EndCase	

dbSelectArea(cAlias)
dbSetOrder(nOrder)
If cAlias == "CTY"
	MsSeek(xFilial()+cChave,.T.)
Else
	MsSeek(xFilial()+cMoeda+cTpSald+cEntid1+cEntid2+Dtos(dData),.T.)
EndIf

If !(FOUND())
	dbSkip(-1)
	lNaoAchei := .T.
Else	//Verificar se existe algum registro de zeramento na mesma data 
	dbSkip()
    If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
          dbSkip(-1)
    EndIf 
EndIf

Do Case
Case cAlias == 'CTV' 
	If cHeader == 'CTD'
		cCond := cEntid1 == CTV->CTV_ITEM .And. cEntid2 == CTV->CTV_CUSTO
		nOrdemLP	:= 6                                                  
		bCondLP  	:= { || (	CTV->CTV_FILIAL == xFilial("CTV") .And.;
								CTV->CTV_ITEM == cEntid1 .And. CTV->CTV_CUSTO == cEntid2 .And.;
								CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_LP == "Z" .And.;
								dDataLp <= dData) }		
	ElseIf cHeader == 'CTT'
		cCond := cEntid1 == CTV->CTV_CUSTO .And. cEntid2 == CTV->CTV_ITEM
		nOrdemLP	:= 7
		bCondLP  	:= { || (	CTV->CTV_FILIAL == xFilial("CTV") .And.;
		 						CTV->CTV_CUSTO == cEntid1 .And. CTV->CTV_ITEM == cEntid2 .And.;
								CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_LP == "Z" .And.;
								dDataLp <= dData) }		
	EndIf           
Case cAlias == 'CTW'
	If cHeader == 'CTH'
		cCond := cEntid1 == CTW->CTW_CLVL .And. cEntid2 == CTW->CTW_CUSTO
		nOrdemLP	:= 6		
		bCondLP  	:= { || (	CTW->CTW_FILIAL == xFilial("CTW") .And.;
		 						CTW->CTW_CLVL == cEntid1 .And. CTW->CTW_CUSTO == cEntid2 .And.;
								CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_LP == "Z" .And.;
								dDataLp <= dData) }		
	ElseIf cHeader == 'CTT'
		cCond := cEntid1 == CTW->CTW_CUSTO .And. cEntid2 == CTW->CTW_CLVL
		nOrdemLP	:= 7
		bCondLP  	:= { || (	CTW->CTW_FILIAL == xFilial("CTW") .And.;
		 						CTW->CTW_CUSTO == cEntid1 .And. CTW->CTW_CLVL == cEntid2 .And.;
								CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_LP == "Z" .And.;
								dDataLp <= dData) }		
	EndIf           
Case cAlias == 'CTX'
	If cHeader == 'CTH'
		cCond := cEntid1 == CTX->CTX_CLVL .And. cEntid2 == CTX->CTX_ITEM
		nOrdemLP	:= 7		
		bCondLP  	:= { || (	CTX->CTX_FILIAL == xFilial("CTX") .And.;
		 						CTX->CTX_CLVL == cEntid1 .And. CTX->CTX_ITEM == cEntid2 .And.;
								CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_LP == "Z" .And.;
								dDataLp <= dData) }
		
	ElseIf cHeader == 'CTD'
		cCond := cEntid1 == CTX->CTX_ITEM .And. cEntid2 == CTX->CTX_CLVL
		nOrdemLP	:= 6		
		bCondLP  	:= { || (	CTX->CTX_FILIAL == xFilial("CTX") .And.;
		 						CTX->CTX_ITEM == cEntid1 .And. CTX->CTX_CLVL == cEntid2 .And.;
								CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_LP == "Z" .And.;
								dDataLp <= dData) }
		
	EndIf              
Case cAlias == 'CTY'
	If  cHeader == 'CTT' .And. cFiltroEnt == 'CTD'	  
		cCond	:= cEntid1 == CTY->CTY_CUSTO .And. cEntid2 == CTY->CTY_CLVL .And. cCodFilEnt == CTY->CTY_ITEM		
	ElseIf cHeader == 'CTT' .And. cFiltroEnt == 'CTH'
		cCond	:= cEntid1 == CTY->CTY_CUSTO .And. cEntid2 == CTY->CTY_ITEM .And. cCodFilEnt == CTY->CTY_CLVL
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTT'
		cCond	:= cEntid1 == CTY->CTY_ITEM .And. cEntid2 == CTY->CTY_CLVL .And. cCodFilEnt == CTY->CTY_CUSTO
	ElseIf cHeader == 'CTD' .And. cFiltroEnt == 'CTH'
		cCond	:= cEntid1 == CTY->CTY_ITEM .And. cEntid2 == CTY->CTY_CUSTO .And. cCodFilEnt == CTY->CTY_CLVL
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTT'
		cCond	:= cEntid1 == CTY->CTY_CLVL .And. cEntid2 == CTY->CTY_ITEM .And. cCodFilEnt == CTY->CTY_CUSTO
	ElseIf cHeader == 'CTH' .And. cFiltroEnt == 'CTD'
		cCond	:= cEntid1 == CTY->CTY_CLVL .And. cEntid2 == CTY->CTY_CUSTO .And. cCodFilEnt == CTY->CTY_ITEM				
	EndIf               
EndCase
	

If (&(cAlias+"->"+cAlias+"_FILIAL") == xFilial() .And. &(cAlias+"->"+cAlias+"_MOEDA") == cMoeda .And.;
	&(cAlias+"->"+cAlias+"_TPSALD") == cTpSald .And.&(cAlias+"->"+cAlias+"_DATA")  <= dData .And. cCond)
	// Movimentacoes na data
	If &(cAlias+"->"+cAlias+"_DATA") == dData
		nDebito		:= &(cAlias+"->"+cAlias+"_DEBITO")
		nCredito	:= &(cAlias+"->"+cAlias+"_CREDIT")
	Endif	
	nAtuDeb		:= &(cAlias+"->"+cAlias+"_ATUDEB")
	nAtuCrd 	:= &(cAlias+"->"+cAlias+"_ATUCRD")
	If lNaoAchei
		// Neste caso, como a data nao foi encontrada, considera-se como saldo anterior
		// o saldo atual do registro anterior! -> dbskip(-1)
		nAntDeb  := &(cAlias+"->"+cAlias+"_ATUDEB")
		nAntCrd  := &(cAlias+"->"+cAlias+"_ATUCRD")
	Else		
		nAntDeb  := &(cAlias+"->"+cAlias+"_ANTDEB")
		nAntCrd  := &(cAlias+"->"+cAlias+"_ANTCRD")
	Endif
	If cRotina = "CTBA210" 
		//Se foi chamado pela rotina de apuracao de lucros/perdas,existe um registro
		//na data solcitada e o saldo nao eh o do proprio zeramento, considero como 
		//saldo anterior, o saldo atual antes do zeramento. 
		If &(cAlias+"->"+cAlias+"_LP")	<> 'Z'
			nAntDeb  := &(cAlias+"->"+cAlias+"_ATUDEB")
			nAntCrd  := &(cAlias+"->"+cAlias+"_ATUCRD")
		Endif
	Endif		
	nSaldoAtu:= nAtuCrd - nAtuDeb
	nSaldoAnt:= nAntCrd - nAntDeb
EndIf                                                   

If lImpAntLP	.And. cAlias <> 'CTY'
	dbSelectArea(cAlias)
	dbSetOrder(nOrdemLP)	
	If MsSeek(xFilial()+"Z"+cMoeda+cTpSald+cEntid1+cEntid2)
		aSldLP	:= CtbSldLP(cAlias,dDataLP,bCondLP,dData)		
		nAtuDeb	-= aSldLP[1]
		nAtuCrd	-= aSldLP[2]		
		nSaldoAtu := nAtuCrd - nAtuDeb
//		If lNaoAchei
			nAntDeb	-= aSldLP[1]
			nAntCrd -= aSldLP[2]    
			nSaldoAnt	:= nAntCrd - nAntDeb
//		EndIf
	EndIf
EndIf

(cAlias)->(RestArea(aSaveArea))
RestArea(aSaveAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtGerComp ³ Autor ³ Simone Mie Sato       ³ Data ³ 14.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Comparativos (6 colunas)      |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpO2 = Objeto oText                                       ³±±
±±³          ³ ExpO3 = Objeto oDlg                                        ³±±
±±³          ³ ExpL1 = lEnd                                               ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 = Conta Inicial                                      ³±±
±±³          ³ ExpC3 = Conta Final                                        ³±±
±±³          ³ ExpC4 = Centro de Custo Inicial                            ³±±
±±³          ³ ExpC5 = Centro de Custo Final                              ³±±
±±³          ³ ExpC6 = Centro de Custo Inicial                            ³±±
±±³          ³ ExpC7 = Centro de Custo Final                              ³±±
±±³          ³ ExpC8 = Item Inicial                                       ³±±
±±³          ³ ExpC9 = Item Final                                         ³±±
±±³          ³ ExpC10= Classe de Valor Inicial                            ³±±
±±³          ³ ExpC11= Classe de Valor Final                              ³±±
±±³          ³ ExpC12= Moeda		                                      ³±±
±±³          ³ ExpC13= Saldo	                                          ³±±
±±³          ³ ExpA1 = Set Of Book	                                      ³±±
±±³          ³ ExpC13= Ate qual segmento sera impresso (nivel)			  ³±±
±±³          ³ ExpC8 = Filtra por Segmento		                          ³±±
±±³          ³ ExpC9 = Segmento Inicial		                              ³±±
±±³          ³ ExpC10= Segmento Final  		                              ³±±
±±³          ³ ExpC11= Segmento Contido em  	                          ³±±
±±³          ³ ExpL2 = Se Imprime Entidade sem movimento                  ³±±
±±³          ³ ExpL3 = Se Imprime Conta                                   ³±±
±±³          ³ ExpN1 = Grupo                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTGerComp(oMeter,oText,oDlg,lEnd,cArqtmp,;
						dDataIni,dDataFim,cAlias,cIdent,cContaIni,;
				  		cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,	cClVlFim,cMoeda,;
				  		cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				  		lNImpMov,lImpConta,nGrupo,cHeader,lImpAntLP,dDataLP,nDivide,cTpVlr,;
				  		lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,lEntid,aEntid,lImpSint,cString,;
				  		cFilUSU,lImpTotS,lImp4Ent,c1aEnt,c2aEnt,c3aEnt,c4aEnt,lAtSlBase,lValMed,lSalAcum,aSelFil,lTodasFil)
						
Local aTamConta		:= TAMSX3("CT1_CONTA")
Local aTamCtaRes	:= TAMSX3("CT1_RES")
Local aTamCC        := TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamItem  	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES")
Local aTamVal		:= TAMSX3("CT2_VALOR")
Local aCtbMoeda		:= {}
Local aSaveArea 	:= GetArea()
Local aCampos
Local aStruTMP		:= {}
Local cChave
Local nTamCta 		:= Len(CriaVar("CT1->CT1_DESC"+cMoeda))
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
Local nTamGrupo		:= Len(CriaVar("CT1->CT1_GRUPO"))
Local nDecimais		:= 0
Local cEntidIni		:= ""
Local cEntidFim		:= ""           
Local cEntidIni1	:= ""
Local cEntidFim1	:= ""
Local cEntidIni2	:= ""
Local cEntidFim2	:= ""
Local cArqTmp1		:= ""
Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
Local lAtSldBase	:= Iif(GetMV("MV_ATUSAL")== "S",.T.,.F.) 
Local lAtSldCmp		:= Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.)
Local nInicio		:= Val(cMoeda)
Local nFinal		:= Val(cMoeda)
Local cFilDe		:= xFilial(cAlias)
Local cFilate		:= xFilial(cAlias)
Local cMensagem		:= ""
Local nMeter		:= 0
Local lTemQry		:= .F.							/// SE UTILIZOU AS QUERYS PARA OBTER O SALDO DAS ANALITICAS
Local nTRB			:= 1
Local nCont			:= 0 
Local dDataAnt		:= CTOD("  /  /  ")
Local cFilXAnt		:= ""
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )

#IFDEF TOP
	Local nMin	:= 0 
	Local nMax	:= 0 
#ENDIF

cIdent		:=	Iif(cIdent == Nil,'',cIdent)
nGrupo		:=	Iif(nGrupo == Nil,2,nGrupo)                                                 
cHeader		:= Iif(cHeader == Nil,'',cHeader)

DEFAULT lImpSint	:= .F.                                              
DEFAULT cMoeda		:= "01"		//// SE NAO FOR INFORMADA A MOEDA ASSUME O PADRAO 01
DEFAULT lEntid		:= .F.
DEFAULT lMeses		:= .F.
DEFAULT lImpTotS	:= .F.
DEFAULT lImp4Ent	:= .F.
DEFAULT c1aEnt		:= ""
DEFAULT c2aEnt		:= ""
DEFAULT c3aEnt		:= ""
DEFAULT c4aEnt		:= ""
DEFAULT lAtSlBase	:= .T.
DEFAULT lValMed		:= .F.
DEFAULT lSalAcum	:= .F.
DEFAULT lTodasFil   := .F.
dMinData := CTOD("")

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]

aCampos := {{ "CONTA"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
	 		 { "NORMAL"		, "C", 01			, 0 },;			// Situacao
			 { "CTARES"		, "C", aTamCtaRes[1], 0 },;  			// Codigo Reduzido da Conta
			 { "DESCCTA"	, "C", nTamCta		, 0 },;  			// Descricao da Conta
             { "CUSTO"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
			 { "CCRES"		, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
			 { "DESCCC" 	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
	         { "ITEM"		, "C", aTamItem[1]	, 0 },; 	 		// Codigo do Item          
			 { "ITEMRES" 	, "C", aTamItRes[1], 0 },;  			// Codigo Reduzido do Item
			 { "DESCITEM" 	, "C", nTamItem		, 0 },;  			// Descricao do Item
             { "CLVL"		, "C", aTamClVl[1]	, 0 },; 	 		// Codigo da Classe de Valor
             { "CLVLRES"	, "C", aTamCVRes[1], 0 },; 		 	// Cod. Red. Classe de Valor
			 { "DESCCLVL"   , "C", nTamClVl		, 0 },;  			// Descricao da Classe de Valor
			 { "COLUNA1"	, "N", aTamVal[1]+2, nDecimais},; 	// Saldo Anterior
   		 	 { "COLUNA2"   	, "N", aTamVal[1]+2	, nDecimais},; 	// Saldo Anterior Debito
 			 { "COLUNA3"   	, "N", aTamVal[1]+2	, nDecimais},; 	// Saldo Anterior Credito
			 { "COLUNA4" 	, "N", aTamVal[1]+2	, nDecimais},;  	// Debito
			 { "COLUNA5" 	, "N", aTamVal[1]+2	, nDecimais},;  	// Credito
			 { "COLUNA6"  	, "N", aTamVal[1]+2	, nDecimais},;  	// Saldo Atual             
			 { "COLUNA7"	, "N", aTamVal[1]+2	, nDecimais},; 	// Saldo Anterior
   		 	 { "COLUNA8"   	, "N", aTamVal[1]+2	, nDecimais},; 	// Saldo Anterior Debito
 			 { "COLUNA9"   	, "N", aTamVal[1]+2	, nDecimais},; 	// Saldo Anterior Credito
			 { "COLUNA10" 	, "N", aTamVal[1]+2	, nDecimais},;  	// Debito
			 { "COLUNA11" 	, "N", aTamVal[1]+2	, nDecimais},;  	// Credito
			 { "COLUNA12"  	, "N", aTamVal[1]+2	, nDecimais},;  	// Saldo Atual               			   
			 { "TIPOCONTA"	, "C", 01			, 0 },;			// Conta Analitica / Sintetica           
 			 { "TIPOCC"  	, "C", 01			, 0 },;			// Centro de Custo Analitico / Sintetico
 			 { "TIPOITEM"	, "C", 01			, 0 },;			// Item Analitica / Sintetica			 
 			 { "TIPOCLVL"	, "C", 01			, 0 },;			// Classe de Valor Analitica / Sintetica			 
  			 { "CTASUP"		, "C", aTamConta[1], 0 },;			// Codigo do Centro de Custo Superior
 			 { "CCSUP"		, "C", aTamCC[1]	, 0 },;			// Codigo do Centro de Custo Superior
			 { "ITSUP"		, "C", aTamItem[1]	, 0 },;			// Codigo do Item Superior
 			 { "CLSUP"	    , "C", aTamClVl[1] , 0 },;			// Codigo da Classe de Valor Superior
			 { "ORDEM"		, "C", 10			, 0 },;			// Ordem
			 { "GRUPO"		, "C", nTamGrupo	, 0 },;			// Grupo Contabil
		     { "TOTVIS"		, "C", 01			, 0 },;			 
		     { "SLDENT"		, "C", 01			, 0 },;			 
		     { "FATSLD"		, "C", 01			, 0 },;			 
		     { "VISENT"		, "C", 01			, 0 },;			 
		     { "IDENTIFI"	, "C", 01			, 0 },;			 			 
		     { "ESTOUR"  	, "C", 01			, 0 },;			//Define se eh conta estourada
			 { "NIVEL1"		, "L", 01			, 0 },;				// Logico para identificar se 
			 { "COLVISAO"	, "N", 01			, 0 },;				// Logico para identificar se 																	// eh de nivel 1 -> usado como
			 { "FILIAL"		, "C", nTamFilial	, 0 }}				// Filial
			 																	// eh de nivel 1 -> usado como
																	// totalizador do relatorio  																

///// TRATAMENTO PARA ATUALIZAÇÃO DE SALDO BASE
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif

//// TRATAMENTO PARA ATUALIZAÇÃO DE SALDOS COMPOSTOS ANTES DE EXECUTAR A QUERY DE FILTRAGEM
Do Case
Case cAlias == 'CTU'
	//Verificar se tem algum saldo a ser atualizado
		//Verificar se tem algum saldo a ser atualizado por entidade
	If cIdent == "CTT"
		cOrigem := 	'CT3'
	ElseIf cIdent == "CTD"      
		cOrigem := 	'CT4'
	ElseIf cIdent == "CTH"
		cOrigem := 	'CTI'		
	Else
		cOrigem := 	'CTI'		
	Endif
	If lFiliais                         	
		For nCont := 1 to Len(aFiliais)
			Ct360Data(cOrigem,'CTU',@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,aFiliais[nCont],,aSelFil,lTodasFil)		
			If !Empty(dMinData) 
				If nCont	== 1 
					dDataAnt	:= dMinData
				Else 
					If dMinData	< dDataAnt			
						dDataAnt	:= dMinData				
					EndIf
				EndIf
			EndIf		
		Next	
		//Menor data de todas as filiais		
		dMinData	:= dDataAnt
	Else	
		Ct360Data(cOrigem,'CTU',@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	Endif
Case cAlias == 'CTV'
	cOrigem := "CT4"
	//Verificar se tem algum saldo a ser atualizado
	Ct360Data(cOrigem,"CTV",@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
Case cAlias == 'CTW'			
	cOrigem		:= 'CTI'	/// HEADER POR CLASSE DE VALORES
	//Verificar se tem algum saldo a ser atualizado
	Ct360Data(cOrigem,"CTW",@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
Case cAlias == 'CTX'			
	cOrigem		:= 'CTI'		
	//Verificar se tem algum saldo a ser atualizado
	Ct360Data(cOrigem,"CTX",@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
EndCase	

DO CASE
CASE cAlias$("CTU/CTV/CTW/CTX/CTY")
	//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
	//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
	//tabelas de saldos compostos.
	If !Empty(dMinData)
		If lAtSldCmp	//Se atualiza saldos compostos
			If lFiliais
				cFilXAnt	:= cFilAnt
				
				For nCont := 1 to Len(aFiliais)
					cFilAnt	:= aFiliais[nCont] 
					cFilDe	:= cFilAnt
					cFilAte	:= cFilAnt
					oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,,aSelFil,lTodasFil)},"","",.F.)
					oProcess:Activate()	
				Next			      
				cFilAnt		:= cFilXAnt
				cFilDe		:= cFilAnt
				cFilAte		:= cFilAnt
			Else
				oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
				oProcess:Activate()	
			EndIf
		Else		//Se nao atualiza os saldos compostos, somente da mensagem
			cMensagem	:= STR0016
			cMensagem	+= STR0017				
			MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
			Return							//atraves da rotina de saldos compostos	
		EndIf    
	EndIf
ENDCASE

/// TRATAMENTO PARA OBTENÇÃO DO SALDO DAS CONTAS ANALITICAS
Do Case
Case cAlias  == "CT7"            
	//Se for Comparativo de Conta por 6 meses/12 meses
	cEntidIni	:= cContaIni
	cEntidFim	:= cContaFim
	If nGrupo == 2
		cChave := "CONTA"
	Else									// Indice por Grupo -> Totaliza por grupo
		cChave := "CONTA+GRUPO"
	EndIf
	#IFDEF TOP		
		If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])				/// SÓ HÁ QUERY SEM O PLANO GERENCIAL
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
			If lMeses				
				If cTpVlr == "S"			/// COMPARATIVO DE SALDO ACUMULADO
					CT7CompQry(dDataIni,dDataFim,cSaldos,cMoeda,cContaIni,cContaFim,aSetOfBook,lVlrZerado,lMeses,aMeses,cString,cFILUSU,lImpAntLP,dDataLP,.T.)                                                           							
				Else						/// COMPARATIVO DE MOVIMENTO DO PERIODO
					CT7CompQry(dDataIni,dDataFim,cSaldos,cMoeda,cContaIni,cContaFim,aSetOfBook,lVlrZerado,lMeses,aMeses,cString,cFILUSU,lImpAntLP,dDataLP,.F.)                                                           			
				Endif
			EndIf	
		EndIf
	#ENDIF
Case cAlias == "CTU" 
	If cIdent == "CTT"
		cEntidIni	:= cCCIni
		cEntidFim	:= cCCFim
		cChave		:= "CUSTO"
	EndIf
Case cAlias == "CT3"            

	If !Empty(aSetOfBook[5])
		cMensagem	:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
		MsgInfo(cMensagem)
		RestArea(aSaveArea)
		Return
	Endif

	If cHeader == "CTT"
		cChave		:= "CUSTO+CONTA"
		cEntidIni1	:= cCCIni
		cEntidFim1	:= cCCFim
		cEntidIni2	:= cContaIni
		cEntidFim2	:= cContaFim
	ElseIf cHeader == "CT1"
		cChave		:= "CONTA+CUSTO"
		cEntidIni1	:= cContaIni
		cEntidFim1	:= cContaFim		
		cEntidIni2	:= cCCIni
		cEntidFim2	:= cCCFim	
	EndIf
	
	#IFDEF TOP	//// MONTA A QUERY E O ARQUIVO TEMPORÁRIO TRBTMP JÁ COM OS SALDOS
		If TcSrvType() != "AS/400"                     			
			CT3CompQry(dDataIni,dDataFim,cCCIni,cCCFim,cContaIni,cContaFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU,cTpVlr=="S")
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		EndIf
	#ENDIF
	
Case cAlias == "CTI"
	If lImp4Ent	//Se for Comparativo de 4 entidades
		#IFDEF TOP	//// MONTA A QUERY E O ARQUIVO TEMPORÁRIO TRBTMP JÁ COM OS SALDOS
			If TcSrvType() != "AS/400"                     			
				CTICmp4Ent(dDataIni,dDataFim,cContaIni,cContafim,cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,;
						cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,cTpVlr,aMeses,cString,cFilUSU)
				If Empty(cFilUSU)
					cFILUSU := ".T."
				Endif
			EndIf
		#ENDIF
	EndIf		
	cChave	:= c1aEnt+"+"+c2aEnt+"+"+c3aEnt+"+"+c4aEnt	
Case cAlias == "CTV"	
	
	If !Empty(aSetOfBook[5])
		cMensagem	:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
		MsgInfo(cMensagem)
		RestArea(aSaveArea)
		Return
	Endif
              
	If cHeader == "CTT"
		cChave	:=	"CUSTO+ITEM"	
		cEntidIni1	:=	cCCIni
		cEntidFim1	:=	cCCFim
		cEntidIni2	:=	cItemIni
		cEntidFim2	:=	cItemFim	         	
	ElseIf cHeader == "CTD"        
		cChave	:=	"ITEM+CUSTO"	
		cEntidIni1	:=	cItemIni
		cEntidFim1	:=	cItemFim
		cEntidIni2	:=	cCCIni 
		cEntidFim2	:=	cCCFim		         	
	EndIf
	#IFDEF TOP	//// MONTA A QUERY E O ARQUIVO TEMPORÁRIO TRBTMP JÁ COM OS SALDOS
		If TcSrvType() != "AS/400"                     			
			CTVCompQry(dDataIni,dDataFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU)
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		EndIf
	#ENDIF
Case cAlias == "CTX"
	If cHeader == "CTH"    
		cChave		:= "CLVL+ITEM"
		cEntidIni1	:=	cClVlIni
		cEntidFim1	:=	cClVlFim
		cEntidIni2	:=	cItemIni
		cEntidFim2	:= cItemFim	
	ElseIf cHeader == "CTD"
		cChave		:= "ITEM+CLVL"
		cEntidIni1	:=	cItemIni
		cEntidFim1	:=	cItemFim	
		cEntidIni2	:=	cClVlIni
		cEntidFim2	:= 	cClVlFim	
	EndIf	
	#IFDEF TOP	//// MONTA A QUERY E O ARQUIVO TEMPORÁRIO TRBTMP JÁ COM OS SALDOS
		If TcSrvType() != "AS/400"                     			
			CTXCompQry(dDataIni,dDataFim,cItemIni,cItemFim,cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU,lImpAntLP,dDataLP)
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		EndIf
	#ENDIF
EndCase

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
   cChave	:= "CONTA"
Endif

cArqTmp := CriaTrab(aCampos, .T.)

	If ( Select ( "cArqTmp" ) <> 0 )
		dbSelectArea ( "cArqTmp" )
		dbCloseArea ()
	Endif
dbUseArea( .T.,, cArqTmp, "cArqTmp", .F., .F. )
	dbSelectArea("cArqTmp")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd	:= CriaTrab(Nil, .F.)

IndRegua("cArqTmp",cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
	cArqTmp1 := CriaTrab(, .F.)
	IndRegua("cArqTmp",cArqTmp1,"ORDEM",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
Endif	

dbSelectArea("cArqTmp")
DbClearIndex()
dbSetIndex(cArqInd+OrdBagExt())

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
	dbSetIndex(cArqTmp1+OrdBagExt())
Endif

#IFDEF TOP  
	If TcSrvType() != "AS/400" .and. Empty(aSetOfBook[5])				/// SÓ HÁ QUERY SEM O PLANO GERENCIAL
		//// SE FOR DEFINIÇÃO TOP 
		If Select("TRBTMP") > 0		/// E O ALIAS TRBTMP ESTIVER ABERTO (INDICANDO QUE A QUERY FOI EXECUTADA)
  			dbSelectArea("TRBTMP")
			aStruTMP := dbStruct()			/// OBTEM A ESTRUTURA DO TMP
	
			dbSelectArea("TRBTMP")
			If ValType(oMeter) == "O"			
				oMeter:SetTotal((cAlias)->(RecCount()))
				oMeter:Set(0)
			EndIf
			dbGoTop()						/// POSICIONA NO 1º REGISTRO DO TMP
	
			While TRBTMP->(!Eof())			/// REPLICA OS DADOS DA QUERY (TRBTMP) PARA P/ O TEMPORARIO EM DISCO
				nMeter++
				If nMeter%1000 = 0
					If ValType(oMeter) == "O"
			    		oMeter:Set(nMeter)				
			   		EndIf	    		
				EndIf

				If &("TRBTMP->("+cFILUSU+")")
					RecLock("cArqTMP",.T.)
					For nTRB := 1 to Len(aStruTMP)
						If Subs(aStruTmp[nTRB][1],1,6) == "COLUNA" .And. nDivide > 1 
							Field->&(aStruTMP[nTRB,1])	:=((TRBTMP->&(aStruTMP[nTRB,1])))/ndivide
						Else
							Field->&(aStruTMP[nTRB,1]) := TRBTMP->&(aStruTMP[nTRB,1])
						EndIf					
					Next 
					cArqTMP->FILIAL	:= cFilAnt
					cArqTMP->(MsUnlock())
				Endif

				TRBTMP->(dbSkip())
			Enddo

			dbSelectArea("TRBTMP")
			dbCloseArea()					/// FECHA O TRBTMP (RETORNADO DA QUERY)
			lTemQry := .T.
		Endif
	EndIf		
#ENDIF

dbSelectArea("cArqTmp")
dbSetOrder(1)

If !Empty(aSetOfBook[5])				// Se houve Indicacao de Plano Gerencial Anexado
	// Monta Arquivo Lendo Plano Gerencial                                   
	// Neste caso a filtragem de entidades contabeis é desprezada!
	// Por enquanto a opcao de emitir o relatorio com Plano Gerencial ainda 
	// nao esta disponivel para esse relatorio. 
	If cAlias $ "CT7"					// Se for Entidade x Conta
		CtbPlGerCm(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,;
					cAlias,cIdent,lImpAntLP,dDataLP,lVlrZerado,lFiliais,aFiliais,lMeses,aMeses,lImpSint,cTpVlr,,,cSaldos,lValMed,lSalAcum)
		dbSetOrder(2)
	Else
		cMensagem	:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
		MsgInfo(cMensagem)	
	EndIf	
Else
	If cAlias $ 'CT7/CTU'		//So Imprime Entidade                                
		#IFDEF TOP
			If lMeses .And. TcSrvType() != "AS/400"
				//So ira gravar as contas sinteticas se mandar imprimir as contas sinteticas ou ambas.
				If lImpSint
					//Gravacao das contas superiores.
					SupCompCt7(oMeter,lMeses,aMeses,cMoeda,cTpVlr)
				Endif
			Else		
		#ENDIF
		CtCmpSoEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,cMoeda,;
		cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cIdent,;
		lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,lImpAntLP,dDataLP,nDivide,;
		cTpVlr,lFiliais,aFiliais,lMeses,aMeses,cFilUsu)
		#IFDEF TOP
			Endif
		#ENDIF		        
		
	ElseIf cAlias == "CT3"			
	
		If lMeses
			#IFNDEF TOP			
				/// SE FOR CODEBASE OU TOP SEM TER PASSADO PELAS QUERYS
				CtCmpComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,aSelFil,lTodasFil)					
			#ELSE
				If TcSrvType() == "AS/400"                     		  					
					CtCmpComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
					cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
					cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,aSelFil,lTodasFil)					
				EndIf	
			#ENDIF        
			
			If lImpSint .Or. lImpTotS
				SupCompMes(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado)
			EndIf			
			
		EndIf			
	ElseIf cAlias == "CTI"
		If lImp4Ent // Se fro comparativo de 4 entidades		
			#IFNDEF TOP					                
				/// SE FOR CODEBASE OU TOP SEM TER PASSADO PELAS QUERYS
				CtCmp4Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContafim,cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,;
						cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,cTpVlr,aMeses,cString,cFilUSU,lAtSlBase,c1aEnt,c2aEnt,c3aEnt,c4aEnt,nDivide)			
			#ELSE
				If TcSrvType() == "AS/400"                     		  								
					CtCmp4Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContafim,cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,;
							cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,cTpVlr,aMeses,cString,cFilUSU,lAtSlBase,c1aEnt,c2aEnt,c3aEnt,c4aEnt,nDivide)			
				EndIf			
			#ENDIF					
		EndIf		
	ElseIf cAlias $ "CTV/CTX"				//// SE FOR ENTIDADE x ITEM CONTABIL
		If lEntid	//Relatorio Comparativo de 1 Entidade por 6 Entidades
		
			#IFNDEF TOP
				CtCmpEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,;
				cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lVlrZerado,aEntid,aSelFil,lTodasFil)							
			#ELSE
				If TcSrvType() == "AS/400"                     		  								
					CtCmpEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,;
					cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
					cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lVlrZerado,aEntid,aSelFil,lTodasFil)				
				EndIf
			#ENDIF  
			
			If lImpSint  // SE DEVE IMPRIMIR AS SINTETICAS
				/// Usa cHeader x cAlias invertidas para compor as entidades sintéticas (neste caso sintetica do CTD ao invés do CTT)
				SupCompEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cAlias,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cHeader,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,lEntid,aEntid)
			Endif			
		Else
		
			/// Relatórios Comparativo 2 Entidades s/ Conta
			#IFNDEF TOP 
				CtCmpComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,aSelFil,lTodasFil)		
			#ELSE
				If TcSrvType() == "AS/400"                     		  					
					CtCmpComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
					cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
					cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,aSelFil,lTodasFil)						
				EndIf
			#ENDIF		
			
			If lImpSint  // SE DEVE IMPRIMIR AS SINTETICAS
				SupCompEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
				cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado)
			Endif

		EndIf
	Endif
EndIf

RestArea(aSaveArea)

Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtCmpSoEnt³ Autor ³Simone Mie Sato        ³ Data ³ 14.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Comparativos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpO2 = Objeto oText                                       ³±±
±±³          ³ ExpO3 = Objeto oDlg                                        ³±±
±±³          ³ ExpL1 = lEnd                                               ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC3 = Da Entidade		                                  ³±±
±±³          ³ ExpC4 = Ate a Entidade                                     ³±±
±±³          ³ ExpC5 = Moeda		                                      ³±±
±±³          ³ ExpC6 = Saldo	                                          ³±±
±±³          ³ ExpA1 = Set Of Book	                                      ³±±
±±³          ³ ExpN1 = Tamanho da descricao             	              ³±±
±±³          ³ ExpC7 = Ate qual segmento sera impresso 	(nivel)		  	  ³±±
±±³          ³ ExpC8 = Filtra por Segmento		                          ³±±
±±³          ³ ExpC9 = Segmento Inicial		                              ³±±
±±³          ³ ExpC10= Segmento Final  		                              ³±±
±±³          ³ ExpC11= Segmento Contido em  	                          ³±±
±±³          ³ ExpL2 = Se imprime sem movimento  	                      ³±±
±±³          ³ ExpC12= Alias do Arquivo          	                      ³±±
±±³          ³ 34-cFilUsu = Filtro informado pelo usuario                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtCmpSoEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidfim,;
					cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					lNImpMov,cAlias,cIdent,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,;
					nInicio,nFinal,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,;
					lMeses,aMeses,cFilUsu)

Local aSaveArea 	:= GetArea()
Local cMascara 		:= ""
Local nPos			:= 0
Local nDigitos		:= 0
Local cEntid			//Codigo da Entidade(Conta,C.Custo,Item ou Classe de valor)
Local cEntidSup			//Codigo da Entidade Superior(Conta,C.Custo,Item ou Classe de valor)
Local cDesc
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nCont			:= 0 
Local nVezes		:= 0 
Local aMovimento	:= {}
Local cCodEnt		:= ""	//Codigo da entidade (conta, c.custo, item ou classe de valor)
Local nTamDesc		:= ""
Local oProcess
Local cDescEnt		:= ""
Local cEntSup		:= ""
Local nTotVezes		:= 0
Local nMeter		:= 0
Local nTotal		:= 0
Local nOrdem		:= 0 
Local cChvAux := ""
Local cFilaux := ""
lFiliais			:= Iif(lFiliais == Nil,.F.,lFiliais)
aFiliais			:= Iif(aFiliais==Nil,{},aFiliais)	
lMeses				:= Iif(lMeses == NIl, .F.,lMeses)
aMeses				:= Iif(aMeses==Nil,{},aMeses)
cIdent	  			:= Iif(cIdent	== Nil,'',cIdent)                       
nDivide 			:= Iif(nDivide == Nil,1,nDivide)

If cAlias == "CT7"
	cMascara	:= aSetOfBook[2]
ElseIf cAlias == "CTU"
	If cIdent == "CTT"
		cMascara	:= aSetOfBook[6]	
	EndIf
EndIf


If !Empty(cSegmento)

	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf	


If cAlias == 'CT7'//SE FOR BALANCETE POR CONTA
	
	dbSelectArea("CT1")
	If ValType(oMeter) == "O"	
		oMeter:SetTotal(CT1->(RecCount()))
		oMeter:Set(0)
	EndIf
	dbSetOrder(3)

	// Posiciona na primeira conta analitica
	MsSeek(xFilial()+"2"+cEntidIni,.T.)

	While !Eof() .And. CT1->CT1_FILIAL == xFilial() .And.;
			CT1->CT1_CONTA <= cEntidFim .And. CT1_CLASSE != "1"
			
		nMeter++
		If nMeter%1000 = 0			
			If ValType(oMeter) == "O"			
    			oMeter:Set(nMeter)				
   			EndIf
   		EndIf

		// Grava conta analitica
		cConta 	:= CT1->CT1_CONTA

		// Conta nao pertencera ao arquivo pois sera filtrado pelo Set Of Book 
		// Escolhido 
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ CT1->CT1_BOOK)
				dbSkip()
				Loop
			EndIf
		EndIf				
	
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(CT1->CT1_CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(CT1->CT1_CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(CT1->CT1_CONTA,nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf	

      	If ! Empty(cFilUsu)
			If ! &( "CT1->("+cFilUsu+")" )		//	Se nao atende o filtro do usuario
				dbSkip()
				Loop
			EndIf
		EndIf
	
		cDesc 		:= &("CT1->CT1_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc 	:= CT1->CT1_DESC01
		Endif
		nTamDesc    := Len(CriaVar("CT1->CT1_DESC"+cMoeda))
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(xFilial()+cConta)
			dbAppend()
			Replace CONTA 		With cConta
			Replace DESCCTA		With cDesc
			Replace TIPOCONTA 	With CT1->CT1_CLASSE
			Replace CTARES    	With CT1->CT1_RES
			Replace NORMAL    	With CT1->CT1_NORMAL
			Replace GRUPO		With CT1->CT1_GRUPO
			Replace ESTOUR 		With CT1->CT1_ESTOUR
		EndIf

		If lFiliais	//Se for Comparativo por Filiais
			nTotVezes := Len(aFiliais)		
		EndIf
		
		If lMeses	//Se for Comparativo por Mes
			nTotVezes := Len(aMeses)
		EndIf
		
		For nVezes := 1 to nTotVezes
			If lFiliais
				aSaldoAnt := SaldoCT7(cConta,dDataIni,cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP,aFiliais[nVezes])
				aSaldoAtu := SaldoCT7(cConta,dDataFim,cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP,aFiliais[nVezes])
			EndIf
			
			If lMeses
				aSaldoAnt := SaldoCT7(cConta,aMeses[nVezes][2],cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP)
				aSaldoAtu := SaldoCT7(cConta,aMeses[nVezes][3],cMoeda,cSaldos,'CTBXFUN',lImpAntLP,dDataLP)			
			EndIf
		
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
				
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont
			
			nSaldoAntD 	:= aSaldoAnt[7]
			nSaldoAntC 	:= aSaldoAnt[8]
	
   			nSaldoAtuD 	:= aSaldoAtu[4]
			nSaldoAtuC 	:= aSaldoAtu[5] 

			nSaldoDeb  := nSaldoAtuD - nSaldoAntD
			nSaldoCrd  := nSaldoAtuC - nSaldoAntC			

			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If cTpVlr == 'M'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoCrd-nSaldoDeb)
				AADD(aMovimento,(nSaldoCrd-nSaldoDeb))				
			ElseIf cTpVlr == 'S'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoAtuC-nSaldoAtuD)			
				AADD(aMovimento,(nSaldoAtuC-nSaldoAtuD))								
			EndIf
			aSaldoAnt	:= {}
			aSaldoAtu	:= {}		
		Next			
		
		// Grava contas sinteticas		
		dbSelectArea("CT1")
		If ValType(oMeter) == "O"		
			oMeter:SetTotal(CT1->(RecCount()))
			oMeter:Set(0)
		EndIf
		dbSetOrder(1)
		
		nReg := Recno()
		cContaSup := CT1->CT1_CTASUP
		If Empty(cContaSup)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
		EndIf		
		MsSeek(xFilial()+cContaSup)
		
		While !Eof() .And. CT1->CT1_FILIAL == xFilial()
			nMeter++
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"
			    	oMeter:Set(nMeter)				
			  	EndIf
		  	EndIf
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif

			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If !MsSeek(cContaSup)
				dbAppend()
				Replace CONTA		With cContaSup
				Replace DESCCTA		With cDesc
				Replace TIPOCONTA	With CT1->CT1_CLASSE
				Replace CTARES    	With CT1->CT1_RES
				Replace NORMAL   	With CT1->CT1_NORMAL
				Replace GRUPO		With CT1->CT1_GRUPO
				Replace ESTOUR 		With CT1->CT1_ESTOUR
			EndIf      
			                         
			For nVezes := 1 to nTotVezes
				If cTpVlr == 'M'
					Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
				ElseIf cTpVlr == 'S'					
					Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
				EndIf
   	    	Next
			
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf		
			MsSeek(xFilial()+cContaSup)
		EndDo  		
		aMovimento	:= {}    	
		dbSelectArea("CT1")
		dbSetOrder(3)
		dbGoTo(nReg)
		dbSkip()
	EndDo	
	               
ElseIf cAlias == "CTU"      
	If cIdent	== "CTT"
		nOrdem	:= 2 
		cCodigo	:= "CUSTO"
		cEntSup	:= "CCSUP"
	EndIf

	dbSelectArea(cIdent)
 	If ValType(oMeter) == "O"    		
 		oMeter:SetTotal((cIdent)->(RecCount()))
		oMeter:Set(0)
	EndIf
	dbSetOrder(nOrdem)

	// Posiciona na primeira conta analitica
	MsSeek(xFilial()+"2"+cEntidIni,.T.)

	While !Eof() .And. CTT->CTT_FILIAL == xFilial() .And.;
		&(cIdent + "_" + cCodigo) <= cEntidFim .And. &(cIdent + "_CLASSE" ) <> "1"

		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"    				
    			oMeter:Set(nMeter)				
   			EndIf
   		EndIf

		// Grava conta analitica
		cCodEnt 	:= &(cIdent + "_" + cCodigo)

		// Conta nao pertencera ao arquivo pois sera filtrado pelo Set Of Book 
		// Escolhido 
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ (cIdent)->&(cIdent + "_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf		
	
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(cCodEnt,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(cCodEnt,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(cCodEnt,nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf	
	
      	If ! Empty(cFilUsu)
			If ! &( "CTT->("+cFilUsu+")" )		//	Se nao atende o filtro do usuario
				dbSkip()
				Loop
			EndIf
		EndIf


		cDescEnt	:= (cIdent)->&(cIdent+"_DESC"+cMoeda)
		
		If Empty(cDescEnt)	// Caso nao preencher descricao da moeda selecionada
			cDescEnt	:= (cIdent)->&(cIdent+"_DESC01")		
		Endif
		
		nTamDesc    := Len(CriaVar(cIdent+"_DESC"+cMoeda))
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		cChvAux := If("FILIAL" $ IndexKey(),xFilial()+cCodEnt, cCodEnt )
		If !MsSeek(cChvAux)
			dbAppend()              
			If cIdent	== "CTT"
				Replace CUSTO 		With cCodent
				Replace DESCCC		With cDescEnt
				Replace TIPOCC	 	With CTT->CTT_CLASSE
				Replace CCRES     	With CTT->CTT_RES
			EndIf
		EndIf

		If lFiliais	//Se for Comparativo por Filiais
			nTotVezes := Len(aFiliais)		
		EndIf
		
		If lMeses	//Se for Comparativo por Mes
			nTotVezes := Len(aMeses)
		EndIf
		
		For nVezes := 1 to nTotVezes
			If lFiliais
				cFilaux := cFilant                                                                    
				cFilant := aFiliais[nVezes]
				aSaldoAnt := SaldoCTU(cIdent,cCodEnt,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP,xFilial("CTU"))
				aSaldoAtu := SaldoCTU(cIdent,cCodEnt,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP,xFilial("CTU"))
				cFilant := cFilaux
			EndIf
			
			If lMeses
				aSaldoAnt := SaldoCTU(cIdent,cCodEnt,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
				aSaldoAtu := SaldoCTU(cIdent,cCodEnt,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)			
			EndIf
		
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
				
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont
			
			nSaldoAntD 	:= aSaldoAnt[7]
			nSaldoAntC 	:= aSaldoAnt[8]
	
   			nSaldoAtuD 	:= aSaldoAtu[4]
			nSaldoAtuC 	:= aSaldoAtu[5] 

			nSaldoDeb  := nSaldoAtuD - nSaldoAntD
			nSaldoCrd  := nSaldoAtuC - nSaldoAntC			

			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If cTpVlr == 'M'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoCrd-nSaldoDeb)
				AADD(aMovimento,(nSaldoCrd-nSaldoDeb))				
			ElseIf cTpVlr == 'S'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoAtuC-nSaldoAtuD)			
				AADD(aMovimento,(nSaldoAtuC-nSaldoAtuD))								
			EndIf
			aSaldoAnt	:= {}
			aSaldoAtu	:= {}		
		Next			
		
		// Grava contas sinteticas		
		dbSelectArea(cIdent)
		If ValType(oMeter) == "O"    			
			oMeter:SetTotal((cIdent)->(RecCount()))
			oMeter:Set(0)
		EndIf
		dbSetOrder(1)
		
		nReg := Recno()
		
		cCodEntSup	:= (cIdent)->&(cIdent+"_"+cEntSup)			

		If Empty(cCodEntSup)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cIdent)
		EndIf		
		MsSeek(xFilial()+cCodEntSup)
		
		While !Eof() .And. (cIdent)->&(cIdent+"_FILIAL")== xFilial()
		
			nMeter++
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"    	
		    		oMeter:Set(nMeter)				
		   		EndIf
	   		EndIf
			cDescEnt	:= (cIdent)->&(cIdent+"_DESC"+cMoeda)
			
			If Empty(cDescEnt)	// Caso nao preencher descricao da moeda selecionada
				cDescEnt	:= (cIdent)->&(cIdent+"_DESC01")		
			Endif	   		

			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If !MsSeek(cCodEntSup)			
				dbAppend()
				If cIdent	== "CTT"
					Replace CUSTO 		With cCodentSup
					Replace DESCCC		With cDescEnt
					Replace TIPOCC	 	With CTT->CTT_CLASSE
					Replace CCRES     	With CTT->CTT_RES
				EndIf				
			EndIf      
			                         
			For nVezes := 1 to nTotVezes
				If cTpVlr == 'M'
					Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
				ElseIf cTpVlr == 'S'					
					Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
				EndIf
   	    	Next
			
			dbSelectArea(cIdent)
			cCodEntSup	:= (cIdent)->&(cIdent+"_"+cEntSup)			

			If Empty((cIdent)->(cIdent+"_"+cCodEntSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cIdent)
				Exit
			EndIf		
			MsSeek(xFilial()+cCodEntSup)
		EndDo  		
		aMovimento	:= {}    	
		dbSelectArea(cIdent)
		dbSetOrder(nOrdem)
		dbGoTo(nReg)
		dbSkip()
	EndDo	

EndIf
RestArea(aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtCmpComp ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Entidade1/Entidade2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpO2 = Objeto oText                                       ³±±
±±³          ³ ExpO3 = Objeto oDlg                                        ³±±
±±³          ³ ExpL1 = lEnd                                               ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC1 = Conta Inicial                                      ³±±
±±³          ³ ExpC2 = Conta Final                                        ³±±
±±³          ³ ExpC3 = Classe de Valor Inicial                            ³±±
±±³          ³ ExpC4 = Classe de Valor Final                              ³±±
±±³          ³ ExpC5 = Moeda		                                      ³±±
±±³          ³ ExpC6 = Saldo	                                          ³±±
±±³          ³ ExpA1 = Set Of Book	                                      ³±±
±±³          ³ ExpN1 = Tamanho da descricao da conta	                  ³±±
±±³          ³ ExpC7 = Ate qual segmento sera impresso (nivel)			  ³±±
±±³          ³ ExpC8 = Filtra por Segmento		                          ³±±
±±³          ³ ExpC9 = Segmento Inicial		                              ³±±
±±³          ³ ExpC10= Segmento Final  		                              ³±±
±±³          ³ ExpC11= Segmento Contido em  	                          ³±±
±±³          ³ ExpL12= Se imprime total acumulado	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                       
Function CtCmpComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClvl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,;
				cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,aSelFil,lTodasFil)
				         
Local aSaveArea 	:= GetArea()
Local cMascara1 	:= ""
Local cMascara2		:= ""
Local nPos			:= 0
Local nDigitos		:= 0
Local cEntid1		:= ""	//Codigo da Entidade Principal
Local cEntid2   	:= "" 	//Codigo da Entidade do Corpo do Relatorio              
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nRegTmp   	:= 0
Local nOrder		:= 0
Local cChave		:= ""
Local bCond1		:= {||.F.}
Local bCond2		:= {||.F.}
Local cCadAlias1	:= ""	//Alias do Cadastro da Entidade Principal
Local cCadAlias2	:= ""	//Alias do Cadastro da Entidade que sera impressa no corpo.
Local cCodEnt1		:= ""	//Codigo da Entidade Principal
Local cCodEnt2		:= ""	//Codigo da Entidade que sera impressa no corpo do relat.
Local cDesc1		:= ""
Local cDesc2		:= ""
Local cDescEnt		:= ""
Local cDescEnt1		:= ""	//Descricao da Entidade Principal                           
Local cDescEnt2		:= ""	//Descricao da Entidade que sera impressa no corpo.                          
Local cCodSup1		:= ""	//Cod.Superior da Entidade Principal
Local cCodSup2		:= ""	//Cod.Superior da Entidade que sera impressa no corpo.
Local nRecno1		:= ""
Local nRecno2		:= ""
Local nTamDesc1		:= ""
Local nTamDesc2		:= ""
Local cOrigem		:= ""
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local dMinData	                                      
Local nTotVezes		:= 0
Local nCont			:= 0 
Local nVezes		:= 0 
Local nTotal		:= 0
Local aMovimento	:= {0,0,0,0,0,0}
Local nMeter		:= 0

DEFAULT aSelFil     := {}
DEFAULT lTodasFil   := .F.

lFiliais			:= Iif(lFiliais == Nil,.F.,lFiliais)
aFiliais			:= Iif(aFiliais==Nil,{},aFiliais)	
lMeses				:= Iif(lMeses == NIl, .F.,lMeses)
aMeses				:= Iif(aMeses==Nil,{},aMeses)
nDivide 			:= Iif(nDivide == Nil,1,nDivide)
lVlrZerado			:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)

Do Case
Case cAlias == 'CT3'    
	If cHeader == 'CTT'
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CT1'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'CONTA'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'CTASUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[2]	//Mascara da Conta
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CT1->CT1_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"	
	EndIf
Case cAlias == 'CTV'     
	cOrigem		:= 'CT4'	
	If cHeader == 'CTT'		//Se for C.Custo/Item
		nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'ITEM'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"
		
	ElseIf cHeader == 'CTD' 	//Se for Item/C.Custo                              	
		nOrder 		:= 1	
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'ITEM' 
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'ITSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item	
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))	
		cDescEnt	:= "DESCITEM"
	EndIf	
Case cAlias == 'CTW'	
	cOrigem		:= 'CTI'	
	If cHeader == 'CTH'//Se for Cl.Valor/C.Custo
		nOrder 		:= 1      
		cCadAlias1	:= 'CTH'	
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'CLVL'  
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'CLSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Classe de Valor
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTT'//Se for C.Custo/Cl.Valor
		nOrder 		:= 2      
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTH'			
		cCodEnt1	:= 'CUSTO'  
		cCodEnt2	:= 'CLVL'
		cCodSup1  	:= 'CCSUP'
		cCodSup2	:= 'CLSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[8]	//Mascara da Classe de Valor	
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"		
	EndIf
Case cAlias == 'CTX'   
	cOrigem		:= 'CTI'	 
	If cHeader == 'CTH'//Se for Cl.Valor/Item
		nOrder 		:= 2      
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTD'//Se for Item/Cl.Valor
		nOrder		:= 1
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTH'
		cCodEnt1	:=	'ITEM'
		cCodEnt2	:=	'CLVL'
		cCodSup1  	:=	'ITSUP'
		cCodSup2	:=	'CLSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item Contab.
		cMascara2	:= aSetOfBook[8]	//Mascara da Cl.Valor
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))				
		cDescEnt	:= "DESCITEM"		
	EndIf
EndCase

cChave 		:= xFilial(cAlias)+cMoeda+cSaldos+cEntidIni1+cEntidIni2+dtos(dDataIni)
//bCond		:= {||&(cAlias+"->"+cAlias+"_FILIAL") == xFilial(cAlias) .And.	&(cAlias+"->"+cAlias+"_"+cCodEnt1) >= cEntidIni1 .And. &(cAlias+"->"+cAlias+"_"+cCodEnt1) <= cEntidFim1 }
bCond1		:= {||&(cCadAlias1+"->"+cCadAlias1+"_FILIAL") == xFilial(cCadAlias1) .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) >= cEntidIni1 .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) <= cEntidFim1 }
bCond2		:= {||&(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial(cCadAlias2) .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) >= cEntidIni2 .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) <= cEntidFim2 }


If cAlias <> "CT3"
	//Verificar se tem algum saldo a ser atualizado
	Ct360Data(cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)

	//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
	//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
	//tabelas de saldos compostos.

	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
		oProcess:Activate()	
	Else		//Se nao atualiza os saldos compostos, somente da mensagem
		If !Empty(dMinData)
			MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
											//atraves da rotina de saldos compostos	
			Return
		EndIf    
	EndIf
EndIf

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara2)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara2
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

dbSelectarea(cCadAlias1)
If ValType(oMeter) == "O"
	oMeter:SetTotal((cCadAlias1)->(RecCount()))
	oMeter:Set(0)
EndIf
dbSetOrder(1)
MsSeek(xFilial()+cEntidIni1,.T.)
                                                       
While !Eof() .And. Eval(bCond1)	
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
   			oMeter:Set(nMeter)				
	  	EndIf
	EndIf
	If &(cCadAlias1+"->"+cCadAlias1+"_CLASSE") <> '2'	//Se for sintetico
		dbSkip()
		Loop
	Endif
	
	//Verifico Set of Book da Entidade Principal	
	If !Empty(aSetOfBook[1])	
		If !(aSetOfBook[1] $ &(cCadAlias1+"->"+cCadAlias1+"_BOOK"))
			dbSkip()
			Loop
		EndIf
    EndIf
    
    cDescEnt1	:= (cCadAlias1+"->"+cCadAlias1+"_DESC")
	cDesc1 		:= &(cDescEnt1+cMoeda)	                     
	If Empty(cDesc1)	// Caso nao preencher descricao da moeda selecionada
		cDesc1 	:= &(cDescEnt1+"01")
	Endif
	cEntid1		:= &(cCadAlias1+"->"+cCadAlias1+"_"+cCodent1)		
	nRecno1		:= Recno()	
	
    dbSelectArea(cCadAlias2)
    dbSetOrder(1)
    MsSeek(xFilial()+cEntidIni2,.T.)
	
	While !Eof() .And. Eval(bCond2) 
	
		If &(cCadAlias2+"->"+cCadAlias2+"_CLASSE") <> '2'	//Se for sintetico
			dbSkip()
			Loop
		Endif
		                                
		//Verifico Set of Book da Entidade do Corpo do Relatorio	
		If !Empty(aSetOfBook[1])			
			If !(aSetOfBook[1] $ &(cCadAlias2+"->"+cCadAlias2+"_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf

		//Caso faca filtragem por segmento de item,verifico se esta dentro 
		//da solicitacao feita pelo usuario. 
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf	                                        
		
		cEntid2		:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodent2)	                               
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cDesc2 		:= &(cDescEnt2+cMoeda)	                 		
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada		
			cDesc2 	:= &(cDescEnt2+"01")
		Endif
		nRecno2		:= Recno()    
	
		If lFiliais	//Se for Comparativo por Filiais
			nTotVezes := Len(aFiliais)		
		EndIf
		
		If lMeses	//Se for Comparativo por Mes
			nTotVezes := Len(aMeses)
		EndIf

		nRecno := &(cAlias)->(Recno())    
	
		For nVezes := 1 to nTotVezes
			If lFiliais                                                                                              				
				aSaldoAnt := SldCmpEnt(cEntid1,cEntid2,dDataIni,cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP,aFiliais[nVezes])
				aSaldoAtu := SldCmpEnt(cEntid1,cEntid2,dDataFim,cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP,aFiliais[nVezes])
			EndIf
		
			If lMeses			
				If cAlias == "CT3"
					aSaldoAnt := SaldoCT3(cEntid2,cEntid1,aMeses[nVezes][2],cMoeda,cSaldos,,lImpAntLP,dDataLP)
					aSaldoAtu := SaldoCT3(cEntid2,cEntid1,aMeses[nVezes][3],cMoeda,cSaldos,,lImpAntLP,dDataLP)
				Else
					aSaldoAnt := SldCmpEnt(cEntid1,cEntid2,aMeses[nVezes][2],cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP)
					aSaldoAtu := SldCmpEnt(cEntid1,cEntid2,aMeses[nVezes][3],cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP)
				EndIf
			EndIf
		
			If nDivide > 1	
				For nCont := 1 To Len(aSaldoAnt)
					aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
				Next nCont
				
				For nCont := 1 To Len(aSaldoAtu)
					aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
				Next nCont
	    	EndIf
    	
			nSaldoAntD 	:= aSaldoAnt[7]
			nSaldoAntC 	:= aSaldoAnt[8]

   			nSaldoAtuD 	:= aSaldoAtu[4]
			nSaldoAtuC 	:= aSaldoAtu[5] 
   	
  			nSaldoDeb  := nSaldoAtuD - nSaldoAntD
			nSaldoCrd  := nSaldoAtuC - nSaldoAntC
			
			If !lVlrZerado
		    	If (nSaldoCrd - nSaldoDeb) == 0	//Se o movimento do periodo for zero.
					Loop	
		    	EndIf	
		    EndIf	      
		    
			cSeek	:= cEntid1+cEntid2		
			
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cSeek)
				dbAppend()   
				Do Case
				Case cAlias == 'CT3'		//Se for Centro de Custo/Conta
					If cHeader == 'CTT'
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace CONTA		With cEntid2
						Replace DESCCTA 	With cDesc2
						Replace TIPOCONTA	With CT1->CT1_CLASSE
						Replace CTASUP 		With CT1->CT1_CTASUP	
						Replace CTARES 		With CT1->CT1_RES								
						Replace GRUPO 		With CT1->CT1_GRUPO
				    EndIF
				Case cAlias == 'CTV'      
					If cHeader	== 'CTT'	//Se for Centro de Custo/Item
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace ITEM 		With cEntid2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES			
					ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
						Replace ITEM 		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CUSTO   	With cEntid2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
					EndIf			
				Case cAlias == 'CTW'
					If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
						Replace CLVL    	With cEntid1
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace CUSTO   	With cEntid2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
					ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
						Replace CLVL    	With cEntid2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					EndIf
				Case cAlias == 'CTX'                   
					If cHeader == 'CTH'	//Se for Cl.Valor/Item
						Replace CLVL    	With cEntid1
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace ITEM		With cEntid2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
					ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
						Replace ITEM		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CLVL    	With cEntid2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					Endif
				EndCase
			EndIf           
			   	
			If cTpVlr == 'M'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoCrd-nSaldoDeb)
			ElseIf cTpVlr == 'S'
				&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoAtuC-nSaldoAtuD)			
			EndIf
			aSaldoAnt	:= {}
			aSaldoAtu	:= {}		
		Next		
		
		dbSelectArea(cCadAlias2)
		dbSetOrder(1)
		dbGoto(nRecno2)
		dbSkip()       		
	Enddo              
	dbSelectarea(cCadAlias1)
	dbSetOrder(1)
	dbGoto(nRecno1)
	dbSkip()
EndDo
/*	
// Grava sinteticas
dbSelectArea("cArqTmp")	
oMeter:SetTotal(cArqTmp->(RecCount()))
oMeter:Set(0)
dbGoTop()  

While!Eof()                                                                         
	nMeter++
   	oMeter:Set(nMeter)				

	nRegTmp := Recno()             	
	aMovimento	:= {}
	For nVezes	:= 1 to nTotVezes
		Aadd(aMovimento, 0)               				
	Next
	
	For nVezes := 1 to nTotVezes
		aMovimento[nVezes] := &("COLUNA"+Alltrim(Str(nVezes,2)))
	Next
	
	dbSelectArea(cCadAlias2)
	dbSetOrder(1)      
	If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias2)
	EndIf		
	MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
		
	While !Eof() .And. &(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial()

		cEntid1	 := &("cArqTmp->"+cCodEnt1)
		cDesc1	 := &("cArqTmp->"+cDescEnt)
		cEntSup2 := &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2)
								
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cDesc2		:= &(cDescEnt2+cMoeda)			        
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada		
			cDesc2	:= &(cDescEnt2+"01")
		Endif

		cSeek 		:= cEntid1+cEntSup2
		
		dbSelectArea(cCadAlias1)
		dbSetOrder(1)
		MsSeek(xFilial(cCadAlias1)+cEntid1)
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			dbAppend()
			Do Case
			Case cAlias == 'CT3'
				If cHeader == 'CTT'
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace CONTA		With cEntSup2
					Replace DESCCTA  	With cDesc2
					Replace TIPOCONTA	With CT1->CT1_CLASSE
					Replace CTASUP 		With CT1->CT1_CTASUP	
					Replace CTARES 		With CT1->CT1_RES							
			    EndIf
			Case cAlias == 'CTV'      
				If cHeader	== 'CTT'	//Se for Centro de Custo/Item
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace ITEM 		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES			
				ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
					Replace ITEM 		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				EndIf			
			Case cAlias == 'CTW'
				If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
					Replace CLVL    	With cEntid1
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
				ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				EndIf
			Case cAlias == 'CTX'                   
				If cHeader == 'CTH'	//Se for Cl.Valor/Item
					Replace CLVL    	With cEntid1 
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace ITEM		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
					Replace ITEM		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				Endif
			EndCase
			
		EndIf    
		
		For nVezes := 1 to nTotVezes
			If cTpVlr == 'M'
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
			EndIf
    	Next
		
		dbSelectArea(cCadAlias2)
		If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias2)
			Exit                     						
		EndIf		

		dbSelectArea(cCadAlias2)
		MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo
*/
RestArea(aSaveArea)

Return				

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBGerCmp ³ Autor ³ Simone Mie Sato       ³ Data ³ 23.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Comparativo entre 2 Tipos de Saldos                         |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                                   ³±±
±±³          ³ oText	= Objeto oText                                    ³±±
±±³          ³ oDlg		= Objeto oDlg                                     ³±±
±±³          ³ lEnd 	= lEnd                                            ³±±
±±³          ³ cArqTmp	= Data Inicial                                    ³±±
±±³          ³ dDataIni = Data Final                                      ³±±
±±³          ³ dDataFim = Alias do Arquivo                                ³±±
±±³          ³ cArq1	= Arquivo Cadastro 1 (Principal)                  ³±±
±±³          ³ cArq2    = Arquivo Cadastro 2 (Auxiliar)                   ³±±
±±³          ³ cContaIni= Conta Inicial                                   ³±±
±±³          ³ cContaFim= Conta Final                                     ³±±
±±³          ³ cCCIni	= Centro de Custo Inicial                         ³±±
±±³          ³ cCCFim	= Centro de Custo Final                           ³±±
±±³          ³ cItemIni = Item Inicial                                    ³±±
±±³          ³ cItemFim = Item Final                                      ³±±
±±³          ³ cClVlIni = Classe de Valor Inicial                         ³±±
±±³          ³ cClvlFim = Classe de Valor Final                           ³±±
±±³          ³ cMoeda	= Moeda		                                      ³±±
±±³          ³ cTpSld1	= Tipo de Saldo 1                                 ³±±
±±³          ³ cTpSld2	= Tipo de Saldo 2                                 ³±±
±±³          ³ aSetOfBook= Set Of Book	                                  ³±±
±±³          ³ cSegmento = Filtra por Segmento		                      ³±±
±±³          ³ cSegIni	= Segmento Inicial		                          ³±±
±±³          ³ cSegFim	= Segmento Final  		                          ³±±
±±³          ³ cFiltSegm = Segmento Contido em  	                      ³±±
±±³          ³ lVariacao0 = Se Considera Variacao 0                       ³±±
±±³          ³ nDivide 	= Fator de Divisao   	                          ³±±
±±³          ³ bVariacao = Bloco de codigo para tratamentos especificos   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGerCmp(oMeter,oText,oDlg,lEnd,cArqtmp,;
					dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFilUSU,lEntSint,aSelFil,lTodasFil)
						
Local aTamConta		:= TAMSX3("CT1_CONTA")
Local aTamCtaRes	:= TAMSX3("CT1_RES")
Local aTamCC        := TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamItem  	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES") 
Local aTamVal		:= TAMSX3("CT2_VALOR")
Local aCtbMoeda		:= {}
Local aSaveArea 	:= GetArea()
Local aCampos

Local cChave
Local cArqTmp1		:= ""
Local cEntidIni		:= ""
Local cEntidFim		:= ""                                         
Local cFilDe		:=  xFilial(cAlias)
Local cFilAte		:=  xFilial(cAlias)
Local cMensagem		:= ""
Local nMeter		:= 0
Local nTamCta 		:= Len(CriaVar("CT1_DESC"+cMoeda))
Local nTamItem		:= Len(CriaVar("CTD_DESC"+cMoeda))
Local nTamCC  		:= Len(CriaVar("CTT_DESC"+cMoeda))
Local nTamClVl		:= Len(CriaVar("CTH_DESC"+cMoeda))
Local nTamGrupo		:= Len(CriaVar("CT1_GRUPO"))
Local nDecimais		:= 0
Local nInicio		:= Val(cMoeda)
Local nFinal		:= Val(cMoeda)
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )
Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
Local lAtSldBase	:= Iif(GetMV("MV_ATUSAL")== "S",.T.,.F.)   
Local lAtSldCmp		:= Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.)
Local lExistX2		:= .T.
Local aAreaX2		:= {}
Local lTemQry		:= .F.
Local nTRB			:= 1


#IFDEF TOP
	Local nMin			:= 0
	Local nMax			:= 0 
#ENDIF

lVariacao0	:= Iif(lVariacao0 == Nil,.F.,lVariacao0)

dMinData := CTOD("")

Default cIdent		:= ""
Default lCt1Sint 	:= .F.
Default cMoeda		:= "01"					//// SE NAO FOR INFORMADA A MOEDA ASSUME O PADRAO 01
DEFAULT lEntSint	:= .F.					//// SE IRA CALCULAR O SALDO DAS SINTETICAS PARA 2ª ENTIDADE (C.CUSTO). BOPS 91037
DEFAULT aSelFil     := {}
DEFAULT lTodasFil   := .F.

nGrupo		:=	Iif(nGrupo == Nil,2,nGrupo)                                                 
// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]

aCampos := {{ "CONTA"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
	 		 { "NORMAL"		, "C", 01			, 0 },;			// Situacao
			 { "CTARES"		, "C", aTamCtaRes[1], 0 },;  			// Codigo Reduzido da Conta
			 { "DESCCTA"	, "C", nTamCta		, 0 },;  			// Descricao da Conta
			 { "SUPERIOR"	, "C", aTamConta[1], 0 },;  			// Codigo da Conta
             { "CUSTO"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
			 { "CCRES"		, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
			 { "DESCCC" 	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
	         { "ITEM"		, "C", aTamItem[1]	, 0 },; 	 		// Codigo do Item          
			 { "ITEMRES" 	, "C", aTamItRes[1], 0 },;  			// Codigo Reduzido do Item
			 { "DESCITEM" 	, "C", nTamItem		, 0 },;  			// Descricao do Item
             { "CLVL"		, "C", aTamClVl[1]	, 0 },; 	 		// Codigo da Classe de Valor
             { "CLVLRES"	, "C", aTamCVRes[1], 0 },; 		 	// Cod. Red. Classe de Valor
			 { "DESCCLVL"   , "C", nTamClVl		, 0 },;  			// Descricao da Classe de Valor
			 { "MOVIMENTO1"	, "N", aTamVal[1]+2, nDecimais},; 	// Movimento Tipo de Saldo 01
   		 	 { "MOVIMENTO2"	, "N", aTamVal[1]+2	, nDecimais},; 	// Movimento Tipo de Saldo 02
 			 { "VARIACAO" 	, "N", aTamVal[1]+2, nDecimais},; 	// Variacao
			 { "TIPOCONTA"	, "C", 01			, 0 },;			// Conta Analitica / Sintetica           
 			 { "TIPOCC"  	, "C", 01			, 0 },;			// Centro de Custo Analitico / Sintetico
 			 { "TIPOITEM"	, "C", 01			, 0 },;			// Item Analitica / Sintetica			 
 			 { "TIPOCLVL"	, "C", 01			, 0 },;			// Classe de Valor Analitica / Sintetica			 
 			 { "CCSUP"		, "C", aTamCC[1]	, 0 },;			// Codigo do Centro de Custo Superior
			 { "ITSUP"		, "C", aTamItem[1]	, 0 },;			// Codigo do Item Superior
 			 { "CLSUP"	    , "C", aTamClVl[1] , 0 },;			// Codigo da Classe de Valor Superior
			 { "ORDEM"		, "C", 10			, 0 },;			// Ordem 	 
			 { "GRUPO"		, "C", nTamGrupo	, 0 },;			// Grupo Contabil
		     { "TOTVIS"		, "C", 01			, 0 },;			 
		     { "SLDENT"		, "C", 01			, 0 },;			 
		     { "FATSLD"		, "C", 01			, 0 },;			 
		     { "VISENT"		, "C", 01			, 0 },;			 
		     { "IDENTIFI"	, "C", 01			, 0 },;			 			 
			 { "NIVEL1"		, "L", 01			, 0 },;				// Logico para identificar se 
		     { "FILIAL"		, "C", nTamFilial		, 0 }}				// eh de nivel 1 -> usado como



If bVariacao <> Nil
	Aadd(aCampos, { "COLUNA_1"	, "N", aTamVal[1]+2, nDecimais})
   	Aadd(aCampos, { "COLUNA_2"	, "N", aTamVal[1]+2, nDecimais})
Endif

///// TRATAMENTO PARA ATUALIZAÇÃO DE SALDO BASE
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld1,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld1,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld2,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld2,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

//// TRATAMENTO PARA ATUALIZAÇÃO DE SALDOS COMPOSTOS ANTES DE EXECUTAR A QUERY DE FILTRAGEM
Do Case
Case cAlias == 'CTU'
	//Verificar se tem algum saldo a ser atualizado por entidade
	If cIdent == "CTT"
		cOrigem := 	'CT3'
	ElseIf cIdent == "CTD"
		cOrigem := 	'CT4'
	ElseIf cIdent == "CTH"
		cOrigem := 	'CTI'		
	Else
		cOrigem := 	'CTI'		
	Endif
Case cAlias == 'CTV'
	cOrigem := "CT4"
	//Verificar se tem algum saldo a ser atualizado
Case cAlias == 'CTW'			
	cOrigem		:= 'CTI'	/// HEADER POR CLASSE DE VALORES
	//Verificar se tem algum saldo a ser atualizado
Case cAlias == 'CTX'			
	cOrigem		:= 'CTI'		
EndCase	

IF cAlias$("CTU/CTV/CTW/CTX")
	Ct360Data(cOrigem,cAlias,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld1,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
		oProcess:Activate()	
	Else		//Se nao atualiza os saldos compostos, somente da mensagem
		If !Empty(dMinData) .and. ( dDataIni >= dMinData .OR. dMinData <= dDataFim )
			cMensagem	:= STR0016
			cMensagem	+= STR0017		
			If !IsBlind()
				MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
         EndIf
			Return							//atraves da rotina de saldos compostos	
		EndIf    
	EndIf
	
	Ct360Data(cOrigem,cAlias,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld2,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
		oProcess:Activate()	
	Else		//Se nao atualiza os saldos compostos, somente da mensagem
		If !Empty(dMinData) .and. ( dDataIni >= dMinData .OR. dMinData <= dDataFim )
			cMensagem	:= STR0016
			cMensagem	+= STR0017				
			If !IsBlind()
				MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
			EndIf
			Return							//atraves da rotina de saldos compostos	
		EndIf    
	EndIf
Endif
/// TRATAMENTO PARA OBTENÇÃO DO SALDO DAS CONTAS ANALITICAS
Do Case
Case cAlias  == "CT7"            
	cEntidIni	:= cContaIni
	cEntidFim	:= cContaFim
	If nGrupo == 2
		cChave := "CONTA"
	Else									// Indice por Grupo -> Totaliza por grupo
		cChave := "CONTA+GRUPO"
	Endif
	#IFDEF TOP
		/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
		If FunName() <> "CTBR380" .And. TcSrvType() != "AS/400" .And. Empty(aSetOfBook[5])		
			Ct7CmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
							cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
							cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)		   
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		Endif
	#ENDIF
Case cAlias == 'CT3'    
	cEntidIni	:= cCCIni
	cEntidFim	:= cCCFim
	cChave   := "CUSTO+CONTA"
	#IFDEF TOP                          
		If TcSrvType() != "AS/400"                     		
			/// EXECUTA QUERY RETORNANDO A ESTRUTURA E SALDOS NO ALIAS TRBTMP
			CT3CmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
						cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
						cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		EndIf
	#ENDIF
Case cAlias =='CT4' 
	cEntidIni	:= cItemIni
	cEntidFim	:= cItemFim
	cChave   := "ITEM+CONTA"
Case cAlias == 'CTI'     
	cEntidIni	:= cClVlIni
	cEntidFim	:= cClvlFim
	cChave   := "CLVL+CONTA"
Case cAlias == 'CTU'
	If cIdent == 'CTT'
		cEntidIni	:= cCCIni
		cEntidFim	:= cCCFim	
		cChave		:= "CUSTO"
	ElseIf cIdent == 'CTD'
		cEntidIni	:= cItemIni
		cEntidFim	:= cItemFim		
		cChave   := "ITEM"
	ElseIf cIdent == 'CTH'
		cEntidIni	:= cClVlIni
		cEntidFim	:= cClvlFim		
		cChave   := "CLVL"
	Endif
	#IFDEF TOP
		If TcSrvType() != "AS/400"                     			
			CTUCmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
						cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
						cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)
			If Empty(cFilUSU)
				cFILUSU := ".T."
			Endif
		EndIf					
	#ENDIF
Case cAlias == 'CTV'           
	If cHeader == 'CTT'
		cChave   := "CUSTO+ITEM"	
		cEntidIni1	:= cCCIni
		cEntidFim1	:= cCCFim
		cEntidIni2	:= cItemIni
		cEntidFim2	:= cItemFim
	ElseIf cHeader == 'CTD'
		cChave   := "ITEM+CUSTO"	
		cEntidIni1	:= cItemIni
		cEntidFim1	:= cItemFim	
		cEntidIni2	:= cCCIni
		cEntidFim2	:= cCCFim
	EndIf
Case cAlias == 'CTW'
	If cHeader	== 'CTT'
		cChave   := "CUSTO+CLVL"			
		cEntidIni1	:=	cCCIni
		cEntidFim1	:=	cCCFim 	            		
		cEntidIni2	:=	cClVlIni
		cEntidFim2	:=	cClVlFim		
	ElseIf cHeader == 'CTH'                
		cChave   := "CLVL+CUSTO"			
		cEntidIni1	:=	cClVlIni
		cEntidFim1	:=	cClVlFim
		cEntidIni2	:=	cCCIni
		cEntidFim2	:=	cCCFim 	
	EndIf	
Case cAlias == 'CTX'
	If cHeader == 'CTD'
		cChave  	 := "ITEM+CLVL"			
		cEntidIni1	:= 	cItemIni
		cEntidFim1	:= 	cItemFim
		cEntidIni2	:= 	cClVlIni
		cEntidFim2	:= 	cClVlFim		
	ElseIf cHeader == 'CTH'
		cChave  	 := "CLVL+ITEM"			
		cEntidIni1	:= 	cClVlIni
		cEntidFim1	:= 	cClVlFim			
		cEntidIni2	:= 	cItemIni 	
		cEntidFim2	:= 	cItemFim 	
	EndIf
EndCase

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
   cChave	:= "CONTA"
Endif

cArqTmp := CriaTrab(aCampos, .T.)

dbUseArea( .T.,, cArqTmp, "cArqTmp", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd	:= CriaTrab(Nil, .F.)

IndRegua("cArqTmp",cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
	cArqTmp1 := CriaTrab(, .F.)
	IndRegua("cArqTmp",cArqTmp1,"ORDEM",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
Endif	

dbSelectArea("cArqTmp")
DbClearIndex()
dbSetIndex(cArqInd+OrdBagExt())

If !Empty(aSetOfBook[5])				// Indica qual o Plano Gerencial Anexado
	dbSetIndex(cArqTmp1+OrdBagExt())
Endif

#IFDEF TOP	/// SE FOR DEFINIÇÃO TOP E TIVER
	If TcSrvType() != "AS/400" .And. 	FunName() <> "CTBR380"				/// E NÃO FOR O RELATÓRIO CTBR380 (VARIACAO MONETARIA)
		If Select("TRBTMP") > 0
		  	dbSelectArea("TRBTMP")
		  	aStruTMP := dbStruct()

			dbSelectArea("TRBTMP")
			If ValType(oMeter) == "O"			
				oMeter:SetTotal((cAlias)->(RecCount()))
				oMeter:Set(0)
			EndIF
			dbGoTop()
	
			While TRBTMP->(!Eof())

				If &("TRBTMP->("+cFILUSU+")")
					RecLock("cArqTMP",.T.)
					For nTRB := 1 to Len(aStruTMP)
						If Subs(aStruTmp[nTRB][1],1,9) == "MOVIMENTO" .And. nDivide > 1 
							Field->&(aStruTMP[nTRB,1])	:=((TRBTMP->&(aStruTMP[nTRB,1])))/ndivide
						Else
				 			Field->&(aStruTMP[nTRB,1]) := TRBTMP->&(aStruTMP[nTRB,1])
						EndIf					
					Next
					cArqTMP->FILIAL	:= cFilAnt
					cArqTMP->(MsUnlock())
				Endif
				nMeter++
				If nMeter%1000 = 0
					If ValType(oMeter) == "O"				
				    	oMeter:Set(nMeter)				
				  	EndIF
			  	EndIf
				TRBTMP->(dbSkip())
			Enddo
  	
			dbSelectArea("TRBTMP")
			dbCloseArea()
			lTemQry := .T.
		Endif	
	Endif
#ENDIF
dbSelectArea("cArqTmp")
dbSetOrder(1)

If !Empty(aSetOfBook[5]) // Indica qual o Plano Gerencial Anexado
	// Monta Arquivo Lendo Plano Gerencial                                   
	// Neste caso a filtragem de entidades contabeis é desprezada!
	//CtbPlGeren(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,cAlias)
	If cAlias = 'CT7'
		CtPlGerSld(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,cAlias,,,,cTpSld1,cTpSld2,,,1,nDivide)
		dbSetOrder(2)
	Else
		cMensagem	:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
		If !IsBlind()		
			MsgAlert(cMensagem)	
		EndIf
	EndIf
Else                                                    
	Do Case
	Case cAlias $ 'CT3'	//Comparativo de 2 Tipos de Saldos (Entidade/Conta)
		 #IFDEF TOP 
			 If TcSrvType() != "AS/400" .And. lTemQry //// JÁ PASSOU PELA QUERY ENTÃO SÓ GERA O SALDO DAS CONTAS SUPERIORES
				 If lEntSint .or. lCt1Sint
			 		CtEntCtSup(oMeter,oText,oDlg,cAlias,.F.,cMoeda,2,,,lEntSint)	
					 /// CtEntCtSup substitui SupCmpCT7 com 2 níveis de entidades.
					 ///SupCmpCt7(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContaFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,nDivide,lVariacao0,lCt1Sint)
				 Endif
			 Else
		 #ENDIF
			 CTSldCtEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContaFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,nDivide,lVariacao0)			
		 #IFDEF TOP 		 
		 	Endif
		 #ENDIF
	Case cAlias $ 'CT7/CTU'	//Comparativo de 2 Tipos de Saldos(Somente 1 Entidade)
		 #IFDEF TOP 
			If TcSrvType() != "AS/400" .And. lTemQry .and. FunName() <> "CTBR380" //// ATUALIZA O SALDO DAS CONTAS SUPERIORES
				If lCt1Sint
					SupCmpEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,nDivide,lVariacao0,nGrupo,bVariacao,cIdent,lCt1Sint,aSelFil,lTodasFil)
				Endif
			Else
		 #ENDIF
			CtSldSoEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,nDivide,lVariacao0,nGrupo,bVariacao,cIdent,aSelFil,lTodasFil)
		 #IFDEF TOP 
		 	Endif
		 #ENDIF
	EndCase	
EndIf

RestArea(aSaveArea)

Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtSldCtEnt³ Autor ³ Simone Mie Sato       ³ Data ³ 24.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Comparativo entre 2 Tipos de Saldos -Entidade / Conta       |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                                   ³±±
±±³          ³ oText	= Objeto oText                                    ³±±
±±³          ³ oDlg		= Objeto oDlg                                     ³±±
±±³          ³ lEnd 	= lEnd                                            ³±±
±±³          ³ cArqTmp	= Data Inicial                                    ³±±
±±³          ³ dDataIni = Data Final                                      ³±±
±±³          ³ dDataFim = Alias do Arquivo                                ³±±
±±³          ³ cArq1	= Arquivo Cadastro 1 (Principal)                  ³±±
±±³          ³ cArq2    = Arquivo Cadastro 2 (Auxiliar)                   ³±±
±±³          ³ cContaIni= Conta Inicial                                   ³±±
±±³          ³ cContaFim= Conta Final                                     ³±±
±±³          ³ cCCIni	= Centro de Custo Inicial                         ³±±
±±³          ³ cCCFim	= Centro de Custo Final                           ³±±
±±³          ³ cItemIni = Item Inicial                                    ³±±
±±³          ³ cItemFim = Item Final                                      ³±±
±±³          ³ cClVlIni = Classe de Valor Inicial                         ³±±
±±³          ³ cClvlFim = Classe de Valor Final                           ³±±
±±³          ³ cMoeda	= Moeda		                                      ³±±
±±³          ³ cTpSld1	= Tipo de Saldo 1                                 ³±±
±±³          ³ cTpSld2	= Tipo de Saldo 2                                 ³±±
±±³          ³ aSetOfBook = Set Of Book	                                  ³±±
±±³          ³ cSegmento = Filtra por Segmento		                      ³±±
±±³          ³ cSegIni	= Segmento Inicial		                          ³±±
±±³          ³ cSegFim	= Segmento Final  		                          ³±±
±±³          ³ cFiltSegm = Segmento Contido em  	                      ³±±
±±³          ³ lVariacao0 = Se Considera Variacao 0                       ³±±
±±³          ³ nDivide 	= Fator de Divisao   	                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTSldCtEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
					cContaFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,;
					cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,;
					lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,;
					nDivide,lVariacao0)

Local aSaveArea := GetArea()
					
Local cEntid
Local cContaSup
Local cDesc
Local cMascara  := aSetOfBook[2] //VERIFICAR
Local cCodEnt	:= ""
Local cCusIni	:= ""
Local cCusFim	:= ""
Local cItemIni	:= ""
Local cItemFim	:= ""
Local cCodRes	:= ""
Local cCodEntRes:= ""              
Local cTipoEnt	:= ""                  
Local cCodTpEnt := ""
Local cDescEnt	:= ""
Local cCadAlias	:= ""
Local nMeter	:= 0

Local nPos		:= 0
Local nDigitos	:= 0
Local nRegTmp   := 0
Local nOrder1	:= 0                                  
Local nOrder2	:= 0
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM")) 
Local nMovSld1	:= 0
Local nMovSld2	:= 0
Local nTotal	:= 0

Local bCond1	:= {||.F.}
Local bCond2	:= {||.F.}

Local oProcess              

#IFDEF TOP
	Local cCondCT1	:= ""     
	Local cCondEnt	:= ""                        	
	Local cCondFil	:= ""		
	Local cContaEnt	:= ""                           	
	Local cFilCT1	:= ""	
	Local cFilEnt	:= ""	
	Local cOrderBy	:= ""	
	Local cQuery 	:= ""	
	Local cSelect	:= ""          	
	Local nMin		:= 0	
	Local nMax		:= 0      	
#ENDIF

lVariacao0	:= Iif(lVariacao0 == Nil,.T.,lVariacao0)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)


// Verifica Filtragem por Segmento da  Conta
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

#IFDEF TOP                                              
	//So ira executar as querys se o balancete for ITEM/CONTA ou CLVL/CONTA
	If TcSrvType() != "AS/400" .And. cAlias $ 'CT3/CT4/CTI'
		//Se os saldos basicos nao foram atualizados na dig. lancamentos contab. 
		If !lAtSldBase
		dIniRep := ctod("")
		  	If Need2Reproc(dDataFim,cMoeda,cTpSld1,@dIniRep) 
				//Chama Rotina de Atualizacao de Saldos Basicos.
				oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld1,.T.,cMoeda) },"","",.F.)
				oProcess:Activate()						
			EndIf
		
		dIniRep := ctod("")
		  	If Need2Reproc(dDataFim,cMoeda,cTpSld2,@dIniRep) 
				//Chama Rotina de Atualizacao de Saldos Basicos.
				oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld2,.T.,cMoeda) },"","",.F.)
				oProcess:Activate()						
			EndIf
		EndIf                       
	
		If cAlias == "CT3"
			cFilEnt 	:=	Iif(Empty(xFilial("CTT")),"C","E")		
			cCadAlias   := "CTT"
			cSelect		:= "ARQ.CT3_CUSTO CODENT, CAD.CTT_RES ENTRES, CAD.CTT_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTT_CCSUP ENTSUP, CAD.CTT_CLASSE ENTCLASSE, "
			cSelect		+= "CAD.CTT_DESC" + cMoeda+ " DESCENT "   
			cCondEnt	:= " ARQ.CT3_CUSTO BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 
			cCondEnt   	+= " ( ARQ.CT3_CUSTO = CAD.CTT_CUSTO " 
			cOrderBy	:= " ARQ.CT3_CUSTO, ARQ.CT3_CONTA"    
		ElseIf cAlias == "CT4"
			cFilEnt 	:=	Iif(Empty(xFilial("CTD")),"C","E")		
			cCadAlias   := "CTD"                                       
			cSelect		:= "ARQ.CT4_ITEM CODENT, CAD.CTD_RES ENTRES, CAD.CTD_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTD_ITSUP ENTSUP, CAD.CTD_CLASSE ENTCLASSE, "
			cSelect		+= "CAD.CTD_DESC" + cMoeda+ " DESCENT "   
			cCondEnt	:= " ARQ.CT4_ITEM BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 
			cCondEnt   	+= " ( ARQ.CT4_ITEM = CAD.CTD_ITEM " 
			cOrderBy	:= " ARQ.CT4_ITEM, ARQ.CT4_CONTA"    
		ElseIf cAlias == "CTI"			
			cFilEnt		:=	Iif(Empty(xFilial("CTH")),"C","E")
			cCadAlias	:= "CTH"
			cSelect		:= "ARQ.CTI_CLVL CODENT, CAD.CTH_RES ENTRES, CAD.CTH_BOOK ENTBOOK, "
			cSelect		+= "CAD.CTH_CLSUP ENTSUP, CAD.CTH_CLASSE ENTCLASSE, "
			cSelect		+= "CAD.CTH_DESC" + cMoeda+ " DESCENT "   			
			cCondEnt	:= " ARQ.CTI_CLVL BETWEEN '" + cEntidIni + "' AND '" + cEntidFim + "' AND " 			
			cCondEnt   	+= " ( ARQ.CTI_CLVL = CAD.CTH_CLVL " 
			cOrderBy	:= " ARQ.CTI_CLVL, ARQ.CTI_CONTA"
		EndIf

		cFilCT1 :=	Iif(Empty(xFilial("CT1")),"C","E")
		
		If cFilEnt == "E"		//Se for Exclusivo
			cCondFil := " AND ARQ."+cAlias+"_FILIAL = '" + xFilial(cCadAlias) +"' ) AND "
		Else                                                  
			cCondFil := " ) AND " 
		EndIf			

		If cFilCT1 == "E"		//Se for Exclusivo
			cCondCT1 := " AND ARQ."+cAlias+"_FILIAL = '" + xFilial("CT1") +"' ) AND "
		Else                                                  
			cCondCT1 := " ) AND " 
		EndIf			
		
		cOrder := SqlOrder(indexKey())
		cContaEnt := "cContaEnt"   		
	
		cQuery := "SELECT DISTINCT ARQ."+cAlias+"_FILIAL FILIAL, ARQ."+cAlias+"_CONTA CONTA, "
		cQuery += "CT1.CT1_RES CTARES, CT1.CT1_BOOK CTBOOK, CT1.CT1_CTASUP CTASUP, CT1.CT1_CLASSE CTACLASSE, CT1.CT1_NORMAL CTANORMAL, CT1.CT1_GRUPO CTAGRUPO, "		  
		cQuery += "CT1.CT1_DESC" + cMoeda+ " DESCCTA, "   
		cQuery += cSelect
		cQuery += "FROM " + RetSqlName(cAlias)+" ARQ ,"
		cQuery += " " + RetSqlName(cCadAlias)+" CAD ,"
		cQuery += " " + RetSqlName("CT1")+" CT1 "
		cQuery += "WHERE CT1_CLASSE = '2' AND ARQ."+cAlias+"_FILIAL = '" + xFilial(cAlias) + "'" 
		cQuery += " AND ARQ."+cAlias+"_MOEDA ='"+cMoeda+"' " 
		cQuery += " AND (ARQ."+cAlias+"_CONTA = CT1.CT1_CONTA " 		
		cQuery += cCondCT1                                      
		cQuery += cCondEnt
		cQuery += cCondFil 				
		cQuery += "ARQ."+cAlias+"_CONTA BETWEEN '" + cContaIni + "' AND '" + cContaFim + "' AND " 				
		cQuery += "(ARQ."+cAlias+"_TPSALD ='"+cTpSld1+"' OR ARQ."+cAlias+"_TPSALD ='"+cTpSld2 + "') AND "
		cQuery += "ARQ.D_E_L_E_T_ = ' ' "				
		cQuery += "ORDER BY "
		cQuery += cOrderBy		
		cQuery := ChangeQuery(cQuery)		   

		If ( Select ( "cContaEnt" ) <> 0 )
			dbSelectArea ( "cContaEnt" )
			dbCloseArea ()
		Endif                                                               
		
	  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cContaEnt,.T.,.F.)
		aStru := (cAlias)->(dbStruct())		
		
		dbSelectArea(cContaEnt)
		While !Eof()						
	
			If !Empty(aSetOfBook[1])	
				If !(aSetOfBook[1] $ cContaEnt->CTBOOK)
				 	dbSelectArea(cContaEnt)
					dbSkip()
					Loop
				EndIf
			Endif                 
			
			//Caso faca filtragem por segmento de item,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(cContaEnt->CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSelectArea(cContaEnt)
						dbSkip()
						Loop
					EndIf	
				Else
 					If Substr(cContaEnt->CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(cContaEnt->CONTA,nPos,nDigitos) > Alltrim(cSegFim)
						dbSelectArea(cContaEnt)						
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	
			
	  		//Calculo dos saldos
			If cAlias == 'CT3'
				nMovSld1	:= MovCusto(cContaEnt->CONTA,cContaEnt->CODENT,dDataIni,dDataFim,cMoeda,cTpSld1,3)				
				nMovSld2	:= MovCusto(cContaEnt->CONTA,cContaEnt->CODENT,dDataIni,dDataFim,cMoeda,cTpSld2,3)						
			Endif

	  		If !lVariacao0
				If 	nMovSld1 = 0 .And. nMovSld2 = 0
					dbSkip()
					Loop
				EndIf	
			EndIf	
		
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cContaEnt->CODENT+cContaEnt->CONTA)
				dbAppend()
				Replace CONTA 		With cContaEnt->CONTA
				Replace DESCCTA		With cContaEnt->DESCCTA
				Replace TIPOCONTA 	With cContaEnt->CTACLASSE
				Replace CTARES      With cContaEnt->CTARES
				If cAlias == 'CT3'
					Replace CUSTO	With cContaEnt->CODENT
					Replace CCRES	With cContaEnt->ENTRES
					Replace TIPOCC  With cContaEnt->ENTCLASSE
					Replace DESCCC	With cContaEnt->DESCENT
				ElseIf cAlias == 'CT4'
					Replace ITEM 	 With cContaEnt->CODENT
					Replace ITEMRES  With cContaEnt->ENTRES
					Replace TIPOITEM With cContaEnt->ENTCLASSE
					Replace DESCITEM With cContaEnt->DESCENT
				ElseIf cAlias == 'CTI'
					Replace CLVL 	 With cContaEnt->CODENT
					Replace CLVLRES  With cContaEnt->ENTRES
					Replace TIPOCLVL With cContaEnt->ENTCLASSE
					Replace DESCCLVL With cContaEnt->DESCENT
				Endif   
			Endif               
		
			If nDivide > 1
				nMovSld1 := Round(NoRound((nMovSld1/nDivide),3),2)
				nMovSld2 := Round(NoRound((nMovSld2/nDivide),3),2)
			EndIf	
				
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace MOVIMENTO1 With nMovSld1	//Movimento Tipo de Saldo 1
			Replace MOVIMENTO2 With nMovSld2	//Movimento Tipo de Saldo 2
			
			If nMovSld1 = 0 .Or. nMovSld2 = 0						
				Replace VARIACAO   With 0
			Else
				Replace VARIACAO   With (nMovSld1/nMovSld2) *100
			EndIf
           
			dbSelectArea(cContaEnt)
			dbSkip()
		EndDo	
		
		If ( Select ( "cContaEnt" ) <> 0 )
			dbSelectArea ( "cContaEnt" )
			dbCloseArea ()
		Endif		
	Else
#ENDIF

	 //Se for As/400 ou se nao for Balancete Conta/Item e Balancete Conta/Cl.Valor
	 
	//Chama rotina para refazer os saldos basicos.Foi criado outra rotina porque 
	//nao tenho data inicial nem data final para passar como parametro.
	If !lAtSldBase
		oProcess := MsNewProcess():New({|lEnd|	Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cTpSld1,oProcess,lAtSldBase)},"","",.F.)
		oProcess:Activate()								
		oProcess := MsNewProcess():New({|lEnd|	Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cTpSld2,oProcess,lAtSldBase)},"","",.F.)
		oProcess:Activate()									
	EndIf	

	  
	If cAlias == 'CT3'
		nOrder1 	:= 2
	   	nOrder2		:= 4
		bCond1		:= {||(CTT->CTT_FILIAL == xFilial() .And.	CTT->CTT_CUSTO >= cEntidIni .And.CTT->CTT_CUSTO <= cEntidFim .And. CTT_CLASSE != '1')}
		bCond2		:= {||(CT3->CT3_CUSTO <= cEntidFim)}
		cCadAlias	:= "CTT"                             
		cCodEnt		:= "CUSTO"                                                        
		cCodEntRes	:= "CCRES"
		cCodTpEnt	:= "TIPOCC"
		cDescEntid	:= "DESCCC"
	Elseif cAlias == 'CT4'                                                                
		nOrder1 	:= 2
	    nOrder2		:= 4                                                             
		bCond1		:= {||(CTD->CTD_FILIAL == xFilial() .And.	CTD->CTD_ITEM >= cEntidIni .And.CTD->CTD_ITEM <= cEntidFim .And. CTD_CLASSE != '1')}
		bCond2		:= {||(CT4->CT4_ITEM <= cEntidFim )}
		cCadAlias	:= "CTD"                             
		cCodEnt		:= "ITEM" 
		cCodEntRes	:= "ITEMRES"
		cCodTpEnt	:= "TIPOITEM"
		cCusIni		:= ""
		cCusFim		:= Replicate("Z",nTamCC)   
		cDescEntid	:= "DESCITEM"	
	ElseIf cAlias == 'CTI'
		nOrder1 	:= 2      
		nOrder2		:= 4
		bCond1		:= {||(CTH->CTH_FILIAL == xFilial() .And.	CTH->CTH_CLVL >= cEntidIni .And.CTH->CTH_CLVL <= cEntidFim .And. CTH_CLASSE != '1')}
		bCond2		:= {||(CTI->CTI_CLVL <= cEntidFim)}	
		cCadAlias	:= "CTH"                             
		cCodEnt		:= "CLVL"   
		cCodEntRes	:= "CLVLRES"
		cCodTpEnt	:= "TIPOCLVL"
		cDescEntid	:= "DESCCLVL"	
		cCusIni		:= ""
		cCusFim		:= Replicate("Z",nTamCC)   
		cItemIni	:= ""
		cItemFim	:= Replicate("Z",nTamItem)   	
	Endif

	dbSelectArea(cCadAlias)
	dbSetOrder(nOrder1)

	// Posiciona no primeiro item analitico 
	MsSeek(xFilial()+"2"+cEntidIni,.T.)

	While !Eof() .And. Eval(bCond1)
		                                                            
		// Grava entidade analitica
		cEntid 	 := &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)	
		cCodRes  := &(cCadAlias+"->"+cCadAlias+"_RES")	
		cTipoEnt := &(cCadAlias+"->"+cCadAlias+"_CLASSE")	                              
		cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC"+cMoeda)	                      
		If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
			cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC01")
		Endif

		// Caso tenha escolhido algum Set Of Book, verifico se a classe de valor pertence a esse set.
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ &(cCadAlias+"->"+cCadAlias+"_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf		           	
	
		dbSelectArea("CT1")
		dbSetOrder(1)
		If ValType(oMeter) == "O"		
			oMeter:SetTotal(CT1->(RecCount()))
			oMeter:Set(0)
		EndIF
		MsSeek(xFilial() + cContaIni,.T.)

		While !Eof() .And. CT1_CONTA <= cContaFim
			nMeter++		
			If nMeter%1000 = 0
				If ValType(oMeter) == "O"
			    	oMeter:Set(nMeter)				
			  	EndIf
    		EndIf
			//Caso faca filtragem por segmento de conta,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(CT1_CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSkip()
					Loop	
					EndIf	
				Else
					If 	Substr(CT1_CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(CT1_CONTA,nPos,nDigitos) > Alltrim(cSegFim)
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf

			If CT1_CLASSE = "1"		// Conta sinteticas nao armazenam saldos
				DbSkip()
				Loop
			Endif
		
			// Caso tenha escolhido algum Set Of Book, verifico se a conta pertence a esse set.				
			If !Empty(aSetOfBook[1])
				If !(aSetOfBook[1] $ CT1->CT1_BOOK)
					dbSkip()
					Loop
				EndIf
			EndIf		           	

			cDesc 	:= &("CT1->CT1_DESC"+cMoeda)    
			If Empty(cDesc)                  
				cDesc := CT1->CT1_DESC01
			EndIf

	  		//Calculo dos saldos
			If cAlias == 'CT3'
				nMovSld1	:= MovCusto(CT1->CT1_CONTA,cEntid,dDataIni,dDataFim,cMoeda,cTpSld1,3)				
				nMovSld2	:= MovCusto(CT1->CT1_CONTA,cEntid,dDataIni,dDataFim,cMoeda,cTpSld2,3)						
			Endif

	  		If !lVariacao0
				If 	nMovSld1 = 0 .And. nMovSld2 = 0
					dbSkip()
					Loop
				EndIf	
			EndIf	
		
			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cEntid+CT1->CT1_CONTA)
				dbAppend()
				Replace CONTA 		With CT1->CT1_CONTA
				Replace DESCCTA		With cDesc
				Replace TIPOCONTA 	With CT1->CT1_CLASSE
				Replace CTARES      With CT1->CT1_RES
				If cAlias == 'CT3'
					Replace CUSTO	With cEntid			
					Replace CCRES	With cCodRes
					Replace TIPOCC  With cTipoEnt
					Replace DESCCC	With cDescEnt
				ElseIf cAlias == 'CT4'
					Replace ITEM 	 With cEntid
					Replace ITEMRES  With cCodRes 
					Replace TIPOITEM With cTipoEnt
					Replace DESCITEM With cDescEnt
				ElseIf cAlias == 'CTI'
					Replace CLVL 	 With cEntid			
					Replace CLVLRES  With cCodRes
					Replace TIPOCLVL With cTipoEnt
					Replace DESCCLVL With cDescEnt
				Endif   
			Endif               
		
			If nDivide > 1
				nMovSld1 := Round(NoRound((nMovSld1/nDivide),3),2)
				nMovSld2 := Round(NoRound((nMovSld2/nDivide),3),2)
			EndIf	
				
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			Replace MOVIMENTO1 With nMovSld1	//Movimento Tipo de Saldo 1
			Replace MOVIMENTO2 With nMovSld2	//Movimento Tipo de Saldo 2
			
			If nMovSld1 = 0 .Or. nMovSld2 = 0						
				Replace VARIACAO   With 0
			Else
				Replace VARIACAO   With (nMovSld1/nMovSld2) *100
			EndIf
	
	   		dbSelectArea("CT1")
			dbSkip()
		Enddo
	
	    dbSelectArea(cCadAlias)
   		dbSkip()
	EndDo	
#IfDef TOP
	Endif
#ENDIF
	

// Grava contas sinteticas

dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIF
dbGoTop()  

While!Eof()                                 
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)				
	  	EndIf
	EndIf                                            
	nMovim01	:= MOVIMENTO1
	nMovim02	:= MOVIMENTO2
	nRegTmp 	:= Recno()   
	   
	If cAlias == 'CT3' 
		cEntid 	 := cArqTmp->CUSTO
		cCodRes	 := cArqTmp->CCRES
		cTipoEnt := cArqTmp->TIPOCC
		cDescEnt := cArqTmp->DESCCC
	ElseIf cAlias == 'CT4'      	
		cEntid 	 := cArqTmp->ITEM
		cCodRes	 := cArqTmp->ITEMRES
		cTipoEnt := cArqTmp->TIPOITEM
		cDescEnt := cArqTmp->DESCITEM
	ElseIf cAlias == 'CTI'
		cEntid 	 := cArqTmp->CLVL
		cCodRes	 := cArqTmp->CLVLRES
		cTipoEnt := cArqTmp->TIPOCLVL
		cDescEnt := cArqTmp->DESCCLVL
	EndIf
	
	dbSelectArea("CT1")	
	dbSetOrder(1)      
	cContaSup := cArqTmp->CONTA
	MsSeek(xFilial("CT1")+ cContaSup)
	If Empty(CT1->CT1_CTASUP)
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea("CT1")
	EndIf		

	cContaSup := CT1->CT1_CTASUP
	MsSeek(xFilial("CT1")+ cContaSup)
		
	While !Eof() .And. CT1->CT1_FILIAL == xFilial()

		cDesc := &("CT1->CT1_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := CT1->CT1_DESC01
		Endif
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If ! MsSeek(cEntid+cContaSup)
			dbAppend()
			Replace CONTA		With cContaSup	
			Replace DESCCTA 	With cDesc
			Replace TIPOCONTA	With CT1->CT1_CLASSE
			Replace CTARES		With CT1->CT1_RES
			If cAlias == 'CT3'
				Replace CUSTO With cEntid		 
				Replace CCRES With cCodRes
				Replace TIPOCC With cTipoEnt
				Replace DESCCC With cDescEnt
			ElseIf cAlias == 'CT4'
			    Replace ITEM With cEntid
			    Replace ITEMRES With cCodRes
			    Replace TIPOITEM With cTipoEnt
			    Replace DESCITEM With cDescEnt
			ElseIf cAlias == 'CTI'
				Replace CLVL With cEntid
				Replace CLVLRES With cCodRes  
				Replace TIPOCLVL With cTipoEnt
				Replace DESCCLVL WITH cDescEnt
			EndIf
		EndIf    
		
		Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
		Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		
		If MOVIMENTO1 = 0 .Or. MOVIMENTO2 = 0						
			Replace VARIACAO   With 0
		Else
			Replace VARIACAO   With (MOVIMENTO1/MOVIMENTO2)*100
		EndIf
		
		dbSelectArea("CT1")
		cContaSup := CT1->CT1_CTASUP
		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
			Exit
		EndIf		
		MsSeek(xFilial()+cContaSup)

		dbSelectArea("cArqTmp")
		dbGoto(nRegTmp)
		dbSelectArea("CT1")
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo
RestArea(aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtSldSoEnt³ Autor ³ Simone Mie Sato       ³ Data ³ 24.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Comparativo entre 2 Tipos de Saldos -So Entidade            |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                                   ³±±
±±³          ³ oText	= Objeto oText                                    ³±±
±±³          ³ oDlg		= Objeto oDlg                                     ³±±
±±³          ³ lEnd 	= lEnd                                            ³±±
±±³          ³ cArqTmp	= Data Inicial                                    ³±±
±±³          ³ dDataIni = Data Final                                      ³±±
±±³          ³ dDataFim = Alias do Arquivo                                ³±±
±±³          ³ cArq1	= Arquivo Cadastro 1 (Principal)                  ³±±
±±³          ³ cArq2    = Arquivo Cadastro 2 (Auxiliar)                   ³±±
±±³          ³ cContaIni= Conta Inicial                                   ³±±
±±³          ³ cContaFim= Conta Final                                     ³±±
±±³          ³ cCCIni	= Centro de Custo Inicial                         ³±±
±±³          ³ cCCFim	= Centro de Custo Final                           ³±±
±±³          ³ cItemIni = Item Inicial                                    ³±±
±±³          ³ cItemFim = Item Final                                      ³±±
±±³          ³ cClVlIni = Classe de Valor Inicial                         ³±±
±±³          ³ cClvlFim = Classe de Valor Final                           ³±±
±±³          ³ cMoeda	= Moeda		                                      ³±±
±±³          ³ cTpSld1	= Tipo de Saldo 1                                 ³±±
±±³          ³ cTpSld2	= Tipo de Saldo 2                                 ³±±
±±³          ³ aSetOfBook= Set Of Book	                                  ³±±
±±³          ³ cSegmento = Filtra por Segmento		                      ³±±
±±³          ³ cSegIni	= Segmento Inicial		                          ³±±
±±³          ³ cSegFim	= Segmento Final  		                          ³±±
±±³          ³ cFiltSegm= Segmento Contido em  	                          ³±±
±±³          ³ lVariacao0 = Se Considera Variacao 0                       ³±±
±±³          ³ nDivide 	= Fator de Divisao   	                          ³±±
±±³          ³ bVariacao = Bloco de codigo para tratamentos especificos   ³±± 
±±³          ³ cIdent = Identificador do arquivo que será tratado         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTSldSoEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,;
					cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,;
					lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,;
					nDivide,lVariacao0,nGrupo,bVariacao,cIdent,aSelFil,lTodasFil)
					
Local aSaveArea 	:= GetArea()

Local cDesc
Local cMascara		:= ""

Local nPos			:= 0
Local nDigitos		:= 0
Local nRegTmp   	:= 0
Local nTamDesc		:= ""
Local nMovSld1		:= 0
Local nMovSld2		:= 0
Local nColuna1		:= 0
Local nColuna2		:= 0
Local nTotal		:= 0 
Local nMeter		:= 0

Local oProcess
Local dMinSld1 := cTod("")
Local dMinSld2 := cTod("")

Local lAtSldCmp := Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.) 
Local cMensagem := OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 			

#IFDEF TOP
	Local nMin			:= 0
	Local nMax			:= 0
#ENDIF

DEFAULT aSelFil   := {}
DEFAULT lTodasFil := .F.

lVariacao0	:= Iif(lVariacao0 == Nil,.T.,lVariacao0)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

If cAlias	== 'CT7'
	If !Empty(aSetOfBook[2])
		cMascara	:= aSetOfBook[2]
	EndIf
ElseIf cAlias	== 'CTU'
  		Do Case
  		Case cIdent == 'CTT'
	 		cMascara	:= aSetOfBook[6]			
	 		cOrigem		:= 'CT3'		
 		Case cIdent	== 'CTD'
	 		cMascara	:= aSetOfBook[7]			            		
	 		cOrigem		:= 'CT4'		
		Case cIdent == 'CTH'			
	 		cMascara	:= aSetOfBook[8]	   
	 		cOrigem		:= 'CTI'		
 		EndCase	
EndIf


// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		
					
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld1,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld1,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld2,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld2,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

If cAlias == 'CT7'
		
	dbSelectArea("CT1")
	If ValType(oMeter) == "O"	
		oMeter:SetTotal(CT1->(RecCount()))
		oMeter:Set(0)	
	EndIf
	dbSetOrder(3)

	// Posiciona na primeira conta analitica
	MsSeek(xFilial()+"2"+cEntidIni,.T.)

	While !Eof() .And. 	CT1->CT1_FILIAL == xFilial() .And.;
			CT1->CT1_CONTA <= cEntidFim .And. CT1_CLASSE != "1"
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"			
	    		oMeter:Set(nMeter)				
	   		EndIf
		EndIf
		// Grava conta analitica
		cConta 	:= CT1->CT1_CONTA

		// Conta nao pertencera ao arquivo pois sera filtrado pelo Set Of Book 
		// Escolhido 
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ CT1->CT1_BOOK)
				CT1->(dbSkip())
				Loop
			EndIf
		EndIf		
	
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(CT1->CT1_CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(CT1->CT1_CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(CT1->CT1_CONTA,nPos,nDigitos) > Alltrim(cSegFim)
					CT1->(dbSkip())
					Loop
				EndIf	
			Endif
		EndIf	
	
		//Calculo dos saldos
		If cAlias == 'CT7'
			If cTpSld1 = cTpSld2		// Comparacao de moeda
				nMovSld1 := SaldoCt7(CT1->CT1_CONTA,dDataFim,"01",cTpSld1)[1]
				nMovSld2 := SaldoCt7(CT1->CT1_CONTA,dDataFim,cMoeda,cTpSld2)[1]
			Else
				nMovSld1 := MovConta(CT1->CT1_CONTA,dDataIni,dDataFim,cMoeda,cTpSld1,3)
				nMovSld2 := MovConta(CT1->CT1_CONTA,dDataIni,dDataFim,cMoeda,cTpSld2,3)
			Endif
		Endif

		If !lVariacao0
			If 	nMovSld1 = 0 .And. nMovSld2 = 0
				dbSelectArea("CT1")
				dbSkip()
				Loop
			EndIf	
		EndIf	
		
		If lVariacao0 .And. nMovSld1 = 0 .And. nMovSld2 = 0
			If CtbExDtFim("CT1") 
				If !CtbVlDtFim("CT1",dDataIni) 		
					dbSelectArea("CT1")
					dbSkip()
					Loop				
				EndIf		
			EndIf		
		EndIf

   		cDesc 		:= &("CT1->CT1_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := CT1->CT1_DESC01
		Endif
		nTamDesc    := Len(CriaVar("CT1->CT1_DESC"+cMoeda))
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(xFilial()+cConta)
			dbAppend()
			Replace CONTA 		With cConta
			Replace DESCCTA		With cDesc
			Replace TIPOCONTA 	With CT1->CT1_CLASSE
			Replace CTARES    	With CT1->CT1_RES
			Replace NORMAL    	With CT1->CT1_NORMAL
			Replace GRUPO		With CT1->CT1_GRUPO
		EndIf
	
		If nDivide > 1
			nMovSld1 := Round(NoRound((nMovSld1/nDivide),3),2)
			nMovSld2 := Round(NoRound((nMovSld2/nDivide),3),2)
		EndIf	
				
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace MOVIMENTO1 With nMovSld1	//Movimento Tipo de Saldo 1
		Replace MOVIMENTO2 With nMovSld2	//Movimento Tipo de Saldo 2
		
		If nMovSld1 = 0 .Or. nMovSld2 = 0						
			Replace VARIACAO   With 0
		Else
			Replace VARIACAO   With (nMovSld1/nMovSld2) *100
		EndIf		 		
		
		If bVariacao <> Nil
			Eval(bVariacao)
		Endif		
		
		dbSelectArea("CT1")
		dbSkip()
	End
		

	// Grava contas sinteticas

	dbSelectArea("cArqTmp")	
	If ValType(oMeter) == "O"	
		oMeter:SetTotal(cArqTmp->(RecCount()))
		oMeter:Set(0)
	EndIF
	dbGoTop()  

	While!Eof()                                 
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"	
			   	oMeter:Set(nMeter)				
			 EndIF
		EndIf
		nMovim01	:= MOVIMENTO1
		nMovim02	:= MOVIMENTO2
		If FieldPos("COLUNA_1") > 0
			nColuna1 := COLUNA_1
			nColuna2 := COLUNA_2
		Else
			nColuna1 := nColuna2 := 0.00
		Endif
		nRegTmp 	:= Recno()   
	
		dbSelectArea("CT1")
		dbSetOrder(1)
		MsSeek(xFilial()+cArqTmp->CONTA)	

		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
		EndIf
		
		cContaSup := CT1->CT1_CTASUP
		MsSeek(xFilial()+cContaSup)
	
		While !Eof() .And. CT1->CT1_FILIAL == xFilial()
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If !MsSeek(cContaSup)
				dbAppend()
				Replace CONTA		With cContaSup
				Replace DESCCTA		With cDesc
				Replace TIPOCONTA	With CT1->CT1_CLASSE
				Replace CTARES    	With CT1->CT1_RES
				Replace NORMAL   	With CT1->CT1_NORMAL
				Replace GRUPO		With CT1->CT1_GRUPO
			EndIf    

			Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
			Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		
			If MOVIMENTO1 = 0 .Or. MOVIMENTO2 = 0						
				Replace VARIACAO   With 0
			Else
				Replace VARIACAO   With (MOVIMENTO1/MOVIMENTO2)*100
			EndIf		 		
		   		
			If nColuna1 # 0
				Replace COLUNA_1 With COLUNA_1 + nColuna1
			Endif
		   		
			If nColuna2 # 0
				Replace COLUNA_2 With COLUNA_2 + nColuna2
			Endif
		   		
			If bVariacao <> Nil
				Eval(bVariacao)
			Endif		
		
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf		
			MsSeek(xFilial()+cContaSup)      		
		EndDo
    	
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		dbGoTo(nRegTmp)
		dbSkip()
	EndDo	
		
ElseIf cAlias == 'CTU'
		//Verificar se tem algum saldo a ser atualizado
		If cIdent = 'CTT'                                                                      
			Ct360Data('CT3','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)  
			Ct360Data('CT3','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
		ElseIf cIdent = 'CTD'
			Ct360Data('CT4','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)  
			Ct360Data('CT4','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
		Else                                                                                                     
			Ct360Data('CTI','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil) 
			Ct360Data('CTI','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
		EndIf

		//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
		//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
		//tabelas de saldos compostos.
		If lAtSldCmp 	//Se atualiza saldos compostos no relatorio
			If !Empty(dMinSld1)                            				
				oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld1,cMoeda,dDataIni,cOrigem,dMinSld1,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
				oProcess:Activate()                                 	
			EndIf
			If !Empty(dMinSld2)
				oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld2,cMoeda,dDataIni,cOrigem,dMinSld2,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
				oProcess:Activate()				
			EndIf
		Else
			If (!Empty(dMinSld1) .Or. !Empty(dMinSld2)) .and. ( dDataIni >= dMinData .OR. dMinData <= dDataFim ) 
				cMensagem	:= STR0016
				cMensagem	+= STR0017
				MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
										  					//atraves da rotina de saldos compostos	
				Return
			EndIf    
		EndIf

		Do Case
		Case cIdent == 'CTT'   
			cCodEnt		:= 'CUSTO'
			cCodEntSup	:= 'CCSUP'
			nTamDesc	:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		Case cIdent=='CTD'     
			cCodEnt		:= 'ITEM'
			cCodEntSup  := 'ITSUP'
			nTamDesc	:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))	
		Case cIdent =='CTH'    
			cCodEnt		:= 'CLVL'
			cCodEntSup  := 'CLSUP'     
			nTamDesc	:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		EndCase

		dbSelectArea(cIdent)
		dbSetOrder(1)
		MsSeek(xFilial()+cEntidIni,.T.)

		While 	!Eof() .And. &(cIdent + "_FILIAL") == xFilial() .And.;	
				&(cIdent + "_" + cCodEnt) >= cEntidIni .And.;
				&(cIdent + "_" + cCodEnt) <= cEntidFim

      	  cCodigo :=  &(cIdent + "_" + cCodEnt)		// Codigo Atual
			If !Empty(aSetOfBook[1]) .And. !(aSetOfBook[1] $ &(cIdent+"_BOOK"))
				dbSkip()
				Loop
			Endif                  

			//Caso faca filtragem por segmento de item,verifico se esta dentro 
			//da solicitacao feita pelo usuario. 
			If !Empty(cSegmento)
				If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
					If  !(Substr(cCodigo,nPos,nDigitos) $ (cFiltSegm) ) 
						dbSkip()
						Loop
					EndIf	
				Else
					If 	Substr(cCodigo,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
						Substr(cCodigo,nPos,nDigitos) > Alltrim(cSegFim)
						dbSkip()
						Loop
					EndIf	
				Endif
			EndIf	
                                       
			Do Case
			 Case cIdent == 'CTT'   
	            nMovSld1 :=	MovCusto("",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld1,3) 
	            nMovSld2 :=	MovCusto("",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld2,3)
			 
			 Case cIdent=='CTD'     
	 			   nMovSld1 :=	MovItem("","",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld1,3) 
	 			   nMovSld2 :=	MovItem("","",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld2,3)
			 
			 Case cIdent =='CTH'    
					nMovSld1 :=	MovClass("","","",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld1,3) 
					nMovSld2 :=	MovClass("","","",cCodigo,dDataIni,dDataFim,cMoeda,cTpSld2,3)
			EndCase

			
	  		If !lVariacao0
				If 	nMovSld1 = 0 .And. nMovSld2 = 0
					dbSkip()
					Loop
				EndIf	
			EndIf	
			
			If lVariacao0 .And. nMovSld1 = 0 .And. nMovSld2 = 0
				If CtbExDtFim(cIdent) 
					If !CtbVlDtFim(cIdent,dDataIni) 		
						dbSelectArea(cIdent)
						dbSkip()
						Loop				
					EndIf		
				EndIf		
			EndIf
	  		
			cDesc := &(cIdent+"->"+cIdent+"_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := &(cIdent+"->"+cIdent+"_DESC01")
			Endif

			dbSelectArea("cArqTmp")
			dbSetOrder(1)	
			If !MsSeek(cCodigo)
				dbAppend()   
				If cIdent == 'CTT'
					Replace CUSTO   	With cCodigo
					Replace DESCCC		With cDesc
					Replace TIPOCC 	With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				ElseIf cIdent == 'CTD'
					Replace ITEM 		With cCodigo
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES
				ElseIf cIdent == 'CTH'
					Replace CLVL    	 With cCodigo
					Replace DESCCLVL	 With cDesc
					Replace TIPOCLVL 	 With CTH->CTH_CLASSE
					Replace CLSUP    	 With CTH->CTH_CLSUP
					Replace CLVLRES		 With CTH->CTH_RES
				EndIf
			EndIf           

			If nDivide > 1
				nMovSld1 := Round(NoRound((nMovSld1/nDivide),3),2)
				nMovSld2 := Round(NoRound((nMovSld2/nDivide),3),2)
			EndIf	
				
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			
			Replace MOVIMENTO1 With nMovSld1	//Movimento Tipo de Saldo 1
			Replace MOVIMENTO2 With nMovSld2	//Movimento Tipo de Saldo 2
		
			If nMovSld1 = 0 .Or. nMovSld2 = 0						
				Replace VARIACAO   With 0
			Else
				Replace VARIACAO   With (nMovSld1/nMovSld2) *100
			EndIf		 		
		
			If bVariacao <> Nil
				Eval(bVariacao)
			Endif		
		
		
		dbSelectArea(cIdent)
		dbSkip()
		Enddo   
		
		// Grava sinteticas
		dbSelectArea("cArqTmp")	
		dbGoTop()  

		While!Eof()                                 
                                            
			nMovim01	:= MOVIMENTO1
			nMovim02	:= MOVIMENTO2
			If FieldPos("COLUNA_1") > 0
				nColuna1 := COLUNA_1
				nColuna2 := COLUNA_2
			Else
				nColuna1 := nColuna2 := 0.00
			Endif
			
			nRegTmp := Recno()  
	
			dbSelectArea(cIdent)
			dbSetOrder(1)      
			cEntidSup := &("cArqTmp->"+cCodEntSup)
			If Empty(cEntidSup)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cIdent)
			EndIf		
			MsSeek(xFilial()+ &("cArqTmp->"+cCodEntSup))
		
			While !Eof() .And. &(cIdent+"_FILIAL") == xFilial()
							
				cDesc := &(cIdent+"_DESC"+cMoeda)
				If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
					cDesc := &(cIdent+"_DESC01")
				Endif			
		
				dbSelectArea("cArqTmp")
				dbSetOrder(1)      
				If ! MsSeek(xFilial()+cEntidSup)
					dbAppend()
					If cIdent == 'CTT'
						Replace CUSTO   	With cEntidSup
						Replace DESCCC		With cDesc
						Replace TIPOCC 		With CTT->CTT_CLASSE
						Replace CCSUP 		With CTT->CTT_CCSUP					
						Replace CCRES		With CTT->CTT_RES				
					ElseIf cIdent == 'CTD'
						Replace ITEM 		With cEntidSup
						Replace DESCITEM	With cDesc
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP					
						Replace ITEMRES		With CTD->CTD_RES				
					ElseIf cIdent == 'CTH'
						Replace CLVL 	 With cEntidSup
						Replace DESCCLVL With cDesc
						Replace TIPOCLVL With CTH->CTH_CLASSE
						Replace CLSUP	 With CTH->CTH_CLSUP 
						Replace CLVLRES	 With CTH->CTH_RES				
					EndIf						
				EndIf				

				Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
				Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
			
				If MOVIMENTO1 = 0 .Or. MOVIMENTO2 = 0						
					Replace VARIACAO   With 0
				Else
					Replace VARIACAO   With (MOVIMENTO1/MOVIMENTO2)*100
				EndIf		 		
		   		
				If nColuna1 # 0
					Replace COLUNA_1 With COLUNA_1 + nColuna1
				Endif
		   		
				If nColuna2 # 0
					Replace COLUNA_2 With COLUNA_2 + nColuna2
				Endif
		   		
				If bVariacao <> Nil
					Eval(bVariacao)
				Endif
   		
				cEntidSup := &("cArqTmp->"+cCodEntSup)
				If Empty(cEntidSup)
					dbSelectArea("cArqTmp")
					Replace NIVEL1 With .T.
					dbSelectArea(cIdent)
					Exit                     						
				EndIf		
				dbSelectArea("cArqTmp")
				dbGoto(nRegTmp)
				dbSelectArea(cIdent)
				MsSeek(xFilial()+ cEntidSup)
			EndDo
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSkip()
		EndDo
EndIf
RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtCmpEntid³ Autor ³ Simone Mie Sato       ³ Data ³ 29.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Entidade1/Entidade2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter      = Objeto oMete                                 ³±±
±±³          ³ oText       = Objeto oText                                 ³±±
±±³          ³ ODlg        = Objeto oDlg                                  ³±±
±±³          ³ lEnd     = lEnd                                            ³±±
±±³          ³ dDataIni    = Data Inicial                                 ³±±
±±³          ³ dDataFim    = Data Final                                   ³±±
±±³          ³ cEntidIni1  = Cod. Inicial Entidade Principal              ³±±
±±³          ³ cEntidFim1  = Cod. Final Entidade Principal                ³±±
±±³          ³ cHeader     = Identifica qual a Entidade Principal         ³±±
±±³          ³ cMoeda      = Moeda                                        ³±±
±±³          ³ cSaldos     = Tipo de Saldo                                ³±±
±±³          ³ aSetOfBook  = Set Of Book                                  ³±±
±±³          ³ cSegmento   = Segmento a ser filtrado                      ³±±
±±³          ³ cSegIni     = Segmento Inicial                             ³±±
±±³          ³ cSegFim     = Segmento Final                               ³±±
±±³          ³ cFiltSegm   = Segmento Contido em                          ³±±
±±³          ³ cAlias      =                                              ³±±
±±³          ³ lCusto      =                                              ³±±
±±³          ³ lItem       =                                              ³±±
±±³          ³ lClVl       =                                              ³±±
±±³          ³ lAtSldBase  =                                              ³±±
±±³          ³ lAtSldCmp   =                                              ³±±
±±³          ³ nInicio     = Moeda inicial                                ³±±
±±³          ³ nFinal      = Moeda Final                                  ³±±
±±³          ³ cFilDe		= Da Filial									  ³±±
±±³          ³ cFilAte		= Ate a Filial								  ³±±
±±³          ³ lImpAntLp	= Define se considera Lucros/Perdas			  ³±±
±±³          ³ dDataLP		= Data de Apuracao de Lucros				  ³±±
±±³          ³ nDivide		= Fator de divisao p/ impressao dos valores	  ³±±
±±³          ³ cTpVlr		= Se eh Saldo ou Movimento					  ³±±
±±³          ³ lVlrZerado	= Se imprime com valor zerado				  ³±±
±±³          ³ aEntid		= Matriz contenndo as entid. a serem impressas³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                       
Function CtCmpEntid(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,;
			cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
			cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
			cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lVlrZerado,aEntid,aSelFil,lTodasFil)				
		         
Local aSaveArea 	:= GetArea()
Local aMovimento	:= {0,0,0,0,0,0}

Local cMascara	 	:= ""
Local cEntid		:= ""	//Codigo da Entidade Principal
Local cCodigo		:= ""
Local cCadAlias		:= ""	//Alias do Cadastro da Entidade Principal
Local cDesc			:= ""
Local cDescEnt		:= ""
Local cCodSup 		:= ""	//Cod.Superior da Entidade Principal
Local cOrigem		:= ""
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local nMeter		:= 0

Local nPos			:= 0
Local nDigitos		:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nRegTmp   	:= 0
Local nOrder		:= 0
Local nRecno 		:= ""
Local nTamDesc		:= ""
Local nTotVezes		:= 0
Local nCont			:= 0 
Local nVezes		:= 0 
Local nTotal		:= 0

Local dMinData	                                      

DEFAULT aSelFil     := {}
DEFAULT lTodasFil   := .F.

aEntid  			:= Iif(aEntid ==Nil,{},aEntid)	
nDivide 			:= Iif(nDivide == Nil,1,nDivide)
lVlrZerado			:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)

Do Case
Case cAlias == 'CTV'     
	cOrigem		:= 'CT4'	
	If cHeader == 'CTT'		//Se for C.Custo/Item
		nOrder 		:= 2
		cCadAlias	:= 'CTT'
		cCodEnt 	:= 'CUSTO' 
		cCodSup		:= 'CCSUP'
		cMascara	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		cDescEnt	:= "DESCCC"
		
	ElseIf cHeader == 'CTD' 	//Se for Item/C.Custo                              	
		nOrder 		:= 1	
		cCadAlias	:= 'CTD'
		cCodEnt		:= 'ITEM' 
		cCodSup		:= 'ITSUP'
		cMascara	:= aSetOfBook[7]	//Mascara do Item	
		nTamDesc	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		cDescEnt	:= "DESCITEM"
	EndIf	
Case cAlias == 'CTW'	
	cOrigem		:= 'CTI'	
	If cHeader == 'CTH'//Se for Cl.Valor/C.Custo
		nOrder 		:= 1      
		cCadAlias	:= 'CTH'	
		cCodEnt		:= 'CLVL'  
		cCodSup		:= 'CLSUP'
		cMascara	:= aSetOfBook[8]	//Mascara da Classe de Valor
		nTamDesc	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTT'//Se for C.Custo/Cl.Valor
		nOrder 		:= 2      
		cCadAlias	:= 'CTT'
		cCodEnt		:= 'CUSTO'  
		cCodSup	  	:= 'CCSUP'
		cMascara	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		cDescEnt	:= "DESCCC"		
	EndIf
Case cAlias == 'CTX'   
	cOrigem		:= 'CTI'	 
	If cHeader == 'CTH'//Se for Cl.Valor/Item
		nOrder 		:= 2      
		cCadAlias	:= 'CTH'
		cCodEnt		:= 'CLVL'
		cCodSup		:= 'CLSUP'      
		cMascara	:= aSetOfBook[8]	//Mascara da Cl.Valor
		nTamDesc	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTD'//Se for Item/Cl.Valor
		nOrder		:= 1
		cCadAlias	:= 'CTD'
		cCodEnt		:=	'ITEM'
		cCodSup  	:=	'ITSUP'
		cMascara	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		cDescEnt	:= "DESCITEM"		
	EndIf
EndCase

//cChave 		:= xFilial(cAlias)+cMoeda+cSaldos+cEntidIni1+cEntidIni2+dtos(dDataIni)
bCond		:= {||&(cCadAlias+"->"+cCadAlias+"_FILIAL") == xFilial(cCadAlias) .And. &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt) >= cEntidIni .And. &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt) <= cEntidFim }


//Verificar se tem algum saldo a ser atualizado
Ct360Data(cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)

//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
//tabelas de saldos compostos.

If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
	oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
	oProcess:Activate()	
Else		//Se nao atualiza os saldos compostos, somente da mensagem
	If !Empty(dMinData)
		MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
										//atraves da rotina de saldos compostos	
		Return
	EndIf    
EndIf

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

dbSelectarea(cCadAlias)
If ValType(oMeter) == "O"
	oMeter:SetTotal((cCadAlias)->(RecCount()))
	oMeter:Set(0)
EndIF
dbSetOrder(1)
MsSeek(xFilial()+cEntidIni,.T.)
                                                       
While !Eof() .And. Eval(bCond)	
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)				
	  	EndIF
	EndIf
	If &(cCadAlias+"->"+cCadAlias+"_CLASSE") <> '2'	//Se for sintetico
		dbSkip()
		Loop
	Endif
	
	//Verifico Set of Book da Entidade Principal	
	If !Empty(aSetOfBook[1])	
		If !(aSetOfBook[1] $ &(cCadAlias+"->"+cCadAlias+"_BOOK"))
			dbSkip()
			Loop
		EndIf

    EndIf
    cCodigo 	:= &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)	//Codigo Atual 
    cDescEnt	:= (cCadAlias+"->"+cCadAlias+"_DESC")
	cDesc 		:= &(cDescEnt+cMoeda)	                     
	If Empty(cDesc)	// Caso nao preencher descricao da moeda selecionada
		cDesc 	:= &(cDescEnt+"01")
	Endif
	cEntid		:= &(cCadAlias+"->"+cCadAlias+"_"+cCodent)		
	nRecno		:= Recno()		
	
	nTotVezes := Len(aEntid)		
	
	//Caso faca filtragem por segmento de item,verifico se esta dentro 
	//da solicitacao feita pelo usuario. 
	If !Empty(cSegmento)
		If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
			If  !(Substr(cCodigo,nPos,nDigitos) $ (cFiltSegm) ) 
				dbSkip()
				Loop
			EndIf	
		Else
			If 	Substr(cCodigo,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
				Substr(cCodigo,nPos,nDigitos) > Alltrim(cSegFim)
				dbSkip()
				Loop
			EndIf	
		Endif
	EndIf	
                                       
	For nVezes := 1 to nTotVezes

		aSaldoAnt := SldCmpEnt(cEntid,aEntid[nVezes],dDataIni,cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP)
		aSaldoAtu := SldCmpEnt(cEntid,aEntid[nVezes],dDataFim,cMoeda,cSaldos,nOrder,cHeader,cAlias,,,lImpAntLP,dDataLP)

		If nDivide > 1	
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
				
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont
    	EndIf
    	
		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]

		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5] 
   	
		nSaldoDeb  := nSaldoAtuD - nSaldoAntD
		nSaldoCrd  := nSaldoAtuC - nSaldoAntC
			
		If !lVlrZerado
	    	If (nSaldoCrd - nSaldoDeb) == 0	//Se o movimento do periodo for zero.
				Loop	
	    	EndIf	
	    EndIf	
	    
		cSeek	:= cEntid
			
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(cSeek)
			dbAppend()   
			Do Case
			Case cAlias == 'CTV'      
				If cHeader	== 'CTT'	//Se for Centro de Custo/Item
					Replace CUSTO   	With cEntid
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
					Replace ITEM 		With cEntid
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				EndIf			
			Case cAlias == 'CTW'
				If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
					Replace CLVL    	With cEntid
					Replace DESCCLVL	With cDesc
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
				ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
					Replace CUSTO   	With cEntid
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
				EndIf
			Case cAlias == 'CTX'                   
				If cHeader == 'CTH'	//Se for Cl.Valor/Item
					Replace CLVL    	With cEntid
					Replace DESCCLVL	With cDesc
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
				ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
					Replace ITEM		With cEntid
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				Endif
			EndCase
		EndIf           
			   	
		If cTpVlr == 'M'
			&("COLUNA"+Str(nVezes,1)) := (nSaldoCrd-nSaldoDeb)
		EndIf                
		
		aSaldoAnt	:= {}
		aSaldoAtu	:= {}		
	Next		
		
	dbSelectArea(cCadAlias)
	dbSetOrder(nOrder)
	dbGoto(nRecno)
	dbSkip()       		
Enddo              
/*	
// Grava sinteticas
dbSelectArea("cArqTmp")	
oMeter:SetTotal(cArqTmp->(RecCount()))
oMeter:Set(0)
dbGoTop()  

While!Eof()                                                                         
	nMeter++
   	oMeter:Set(nMeter)				

	nRegTmp := Recno()  
	aMovimento	:= {0,0,0,0,0,0}    	   		    
	
	For nVezes := 1 to nTotVezes
		aMovimento[nVezes] := &("COLUNA"+Str(nVezes,1))	
	Next
	
	dbSelectArea(cCadAlias)
	dbSetOrder(1)      
	If Empty(&(cCadAlias+"->"+cCadAlias+"_"+cCodSup))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias)
	EndIf		
	MsSeek(xFilial(cCadAlias)+ &("cArqTmp->"+cCodSup))
		
	While !Eof() .And. &(cCadAlias+"->"+cCadAlias+"_FILIAL") == xFilial()

		cEntid	 := &("cArqTmp->"+cCodEnt)
		cDescEnt := (cCadAlias+"->"+cCadAlias+"_DESC")
		cEntSup  := &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)										
		cSeek 	 := cEntSup
		cDesc 	 := &(cDescEnt+cMoeda)			        
		If Empty(cDesc)	// Caso nao preencher descricao da moeda selecionada
			cDesc := &(cDescEnt+"01")
		Endif
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			dbAppend()
			Do Case
			Case cAlias == 'CTV'      
				If cHeader	== 'CTT'	//Se for Centro de Custo/Item
					Replace CUSTO   	With cEntSup
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
					Replace ITEM 		With cEntSup
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				EndIf			
			Case cAlias == 'CTW'
				If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
					Replace CLVL    	With cEntSup
					Replace DESCCLVL	With cDesc
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
				ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
					Replace CUSTO   	With cEntSup
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
				EndIf
			Case cAlias == 'CTX'                   
				If cHeader == 'CTH'	//Se for Cl.Valor/Item
					Replace CLVL    	With cEntSup
					Replace DESCCLVL	With cDesc
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
				ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
					Replace ITEM		With cEntSup
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				Endif
			EndCase
		
		EndIf    
		
		For nVezes := 1 to nTotVezes
			If cTpVlr == 'M'
				Replace &("COLUNA"+	Str(nVezes,1)) With (&("COLUNA"+Str(nVezes,1))+aMovimento[nVezes])
			EndIf
	  	Next
		
		dbSelectArea(cCadAlias)
		If Empty(&(cCadAlias+"->"+cCadAlias+"_"+cCodSup))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias)
			Exit                     						
		EndIf		
		dbSelectArea(cCadAlias)
		MsSeek(xFilial(cCadAlias)+ &("cArqTmp->"+cCodSup))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo
*/
RestArea(aSaveArea)

Return				
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct2EntFil ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arq. Temp. p/ Balancete c/ 2 Entidades filt. pela 3a. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             ³±±
±±³          ³ oText 	  = Controle da regua                             ³±±
±±³          ³ oDlg  	  = Janela                                        ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 ³±±
±±³          ³ dDataFinal = Data Final de processamento                   ³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       ³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         ³±±
±±³          ³ cMoeda     = Moeda		                                  ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   ³±±
±±³          ³ cAlias     = Alias para regua       	                      ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                    ³±±
±±³          ³ lItem      = Considera Item Contabil?                      ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                    ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico ³±±
±±³          ³ lAtSldCmp  = Indica se deve chamar rot atua. saldo composto³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)           ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)              ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?          ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                   ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                       
Function Ct2EntFil(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClvl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,;
				cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,aSelFil,lTodasFil)
				         
Local aSaveArea 	:= GetArea()                                                   

Local nPos			:= 0
Local nDigitos		:= 0
local nSaldoAnt 	:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAtu 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nSldAnt		:= 0
Local nSldAtu		:= 0
Local nRegTmp   	:= 0
Local nMovimento	:= 0 
Local nOrder		:= 0
Local nRecno1		:= 0
Local nRecno2		:= 0
Local nTamDesc1		:= ""
Local nTamDesc2		:= ""
Local nIndex		:= 0
Local nMeter		:= 0
Local nCont			:= 0 
Local nTotal		:= 0

Local cEntid1		:= ""	//Codigo da Entidade Principal
Local cEntid2   	:= "" 	//Codigo da Entidade do Corpo do Relatorio              
Local cCadAlias1	:= ""	//Alias do Cadastro da Entidade Principal
Local cCadAlias2	:= ""	//Alias do Cadastro da Entidade que sera impressa no corpo.
Local cCodEnt1		:= ""	//Codigo da Entidade Principal
Local cCodEnt2		:= ""	//Codigo da Entidade que sera impressa no corpo do relat.
Local cDesc1		:= ""
Local cDesc2		:= ""
Local cDescEnt1		:= ""	//Descricao da Entidade Principal                           
Local cDescEnt2		:= ""	//Descricao da Entidade que sera impressa no corpo.                          
Local cCodSup1		:= ""	//Cod.Superior da Entidade Principal
Local cCodSup2		:= ""	//Cod.Superior da Entidade que sera impressa no corpo.
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local cKey			:= ""
Local cFiltro		:= ""
Local cEntRes1		:= ""
Local cEntRes2		:= ""
Local cClasse1		:= ""
Local cClasse2		:= ""
Local cEntSup1		:= ""
Local cEntSup2		:= ""

Local bCond1		:= {||.F.}
Local bCond2		:= {||.F.}

Local dMinData	                                      

DEFAULT aSelFil     := {}
DEFAULT lTodasFil   := .F.

lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)                                 
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

Do Case
Case cHeader == 'CTT' .And. cFiltroEnt	== 'CTD'
	cCadAlias1	:= 'CTT'
	cCadAlias2	:= 'CTH'
	cCodEnt1	:= 'CUSTO' 
	cCodEnt2	:=	'CLVL'
	cCodSup1	:= 'CCSUP'
	cCodSup2	:= 'CLSUP'		
	nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_ITEM = "'+cCodFilEnt+'"'
	cKey 		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_CUSTO+CTY_CLVL+DTOS(CTY_DATA)" 		
Case cHeader == 'CTT' .And. cFiltroEnt	== 'CTH'	
	cCadAlias1	:= 'CTT'
	cCadAlias2	:= 'CTD'
	cCodEnt1	:= 'CUSTO' 
	cCodEnt2	:=	'ITEM'
	cCodSup1	:= 'CCSUP'
	cCodSup2	:= 'ITSUP'		
	nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_CLVL = "'+cCodFilEnt+'"'
	cKey		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_CUSTO+CTY_ITEM+DTOS(CTY_DATA)" 			    
Case cHeader == 'CTD' .And. cFiltroEnt == 'CTT'
	cCadAlias1	:= 'CTD'
	cCadAlias2	:= 'CTH'
	cCodEnt1	:= 'ITEM' 
	cCodEnt2	:=	'CLVL'
	cCodSup1	:= 'ITSUP'
	cCodSup2	:= 'CLSUP'		
	nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_CUSTO = "'+cCodFilEnt+'"'
	cKey		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_ITEM+CTY_CLVL+DTOS(CTY_DATA)" 			
Case cHeader == 'CTD' .And. cFiltroEnt == 'CTH'
	cCadAlias1	:= 'CTD'
	cCadAlias2	:= 'CTT'
	cCodEnt1	:= 'ITEM' 
	cCodEnt2	:=	'CUSTO'
	cCodSup1	:= 'ITSUP'
	cCodSup2	:= 'CCSUP'		
	nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_CLVL = "'+cCodFilEnt+'"'
	cKey		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_ITEM+CTY_CUSTO+DTOS(CTY_DATA)" 			
Case cHeader == 'CTH' .And. cFiltroEnt == 'CTT'
	cCadAlias1	:= 'CTH'
	cCadAlias2	:= 'CTD'
	cCodEnt1	:= 'CLVL' 
	cCodEnt2	:=	'ITEM'
	cCodSup1	:= 'CLSUP'
	cCodSup2	:= 'ITSUP'		
	nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_CUSTO = "'+cCodFilEnt+'"'
	cKey		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_CLVL+CTY_ITEM+DTOS(CTY_DATA)" 			
Case cHeader == 'CTH' .And. cFiltroEnt == 'CTD'
	cCadAlias1	:= 'CTH'
	cCadAlias2	:= 'CTT'
	cCodEnt1	:= 'CLVL' 
	cCodEnt2	:=	'CUSTO'
	cCodSup1	:= 'CLSUP'
	cCodSup2	:= 'CCSUP'		
	nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
	nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))		
	cDescEnt1	:= "DESCENT1"                     
	cDescEnt2	:= "DESCENT2"
	cFiltro		:= 'CTY_ITEM = "'+cCodFilEnt+'"'
	cKey		:= "CTY_FILIAL+CTY_MOEDA+CTY_TPSALD+CTY_CLVL+CTY_CUSTO+DTOS(CTY_DATA)" 			
EndCase                      

//Cria indice temporario para o arquivo CTY
cIndex	:= CriaTrab(nil,.f.)
IndRegua("CTY",cIndex,cKey,, cFiltro,OemToAnsi(STR0001)) //"Selecionando Registros..."
nIndex	:= RetIndex("CTY")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF             
nOrder	:= (nIndex+1)
dbSetOrder(nOrder)

bCond1		:= {||&(cCadAlias1+"->"+cCadAlias1+"_FILIAL") == xFilial(cCadAlias1) .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) >= cEntidIni1 .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) <= cEntidFim1 }
bCond2		:= {||&(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial(cCadAlias2) .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) >= cEntidIni2 .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) <= cEntidFim2 }


//Verificar se tem algum saldo a ser atualizado
Ct360Data('CTI',,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)

//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
//tabelas de saldos compostos.

If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
	oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,'CTI',dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
	oProcess:Activate()	
Else		//Se nao atualiza os saldos compostos, somente da mensagem
	If !Empty(dMinData)
		MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
										//atraves da rotina de saldos compostos	
		Return
	EndIf    
EndIf

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara2)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara2 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

dbSelectarea(cCadAlias1)
If ValType(oMeter) == "O"
	oMeter:SetTotal((cCadAlias1)->(RecCount()))
	oMeter:Set(0)
EndIf
dbSetOrder(1)
MsSeek(xFilial()+cEntidIni1,.T.)
                                                       
While !Eof() .And. Eval(bCond1)	
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)
		EndIF
	EndIf
	If &(cCadAlias1+"->"+cCadAlias1+"_CLASSE") <> '2'	//Se for sintetico
		dbSkip()
		Loop
	Endif
	
	//Verifico Set of Book da Entidade Principal	
	If !Empty(aSetOfBook[1])	
		If !(aSetOfBook[1] $ &(cCadAlias1+"->"+cCadAlias1+"_BOOK"))
			dbSkip()
			Loop
		EndIf
    EndIf                                                           
	cEntSup1	:= &(cCadAlias1+"->"+cCadAlias1+"_"+cCodSup1)		    
    cDescEnt1	:= (cCadAlias1+"->"+cCadAlias1+"_DESC")
	cDesc1 		:= &(cDescEnt1+cMoeda)		            
	cEntRes1	:= &(cCadAlias1+"->"+cCadAlias1+"_RES")
	cClasse1	:= (cCadAlias1+"->"+cCadAlias1+"_CLASSE")		    
	
	If Empty(cDesc1)	// Caso nao preencher descricao da moeda selecionada
		cDesc1 	:= &(cDescEnt1+"01")
	Endif
	
	cEntid1		:= &(cCadAlias1+"->"+cCadAlias1+"_"+cCodent1)		
	nRecno1		:= Recno()	
	
    dbSelectArea(cCadAlias2)
    dbSetOrder(1)
    MsSeek(xFilial()+cEntidIni2,.T.)
	
	While !Eof() .And. Eval(bCond2) 
	
		If &(cCadAlias2+"->"+cCadAlias2+"_CLASSE") <> '2'	//Se for sintetico
			dbSkip()
			Loop
		Endif
		                                
		//Verifico Set of Book da Entidade do Corpo do Relatorio	
		If !Empty(aSetOfBook[1])			
			If !(aSetOfBook[1] $ &(cCadAlias2+"->"+cCadAlias2+"_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf           
			

		//Caso faca filtragem por segmento de item,verifico se esta dentro 
		//da solicitacao feita pelo usuario. 
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop
				EndIf	
			Else
				If Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2),nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf	                                        

		cEntid2		:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodent2)	                               
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cEntRes2	:= &(cCadAlias2+"->"+cCadAlias2+"_RES")		     				
		cClasse2	:= &(cCadAlias2+"->"+cCadAlias2+"_CLASSE")		    
		cEntSup2	:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2)		     						
		cDesc2 		:= &(cDescEnt2+cMoeda)	            
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada
			cDesc2 	:= &(cDescEnt2+"01")
		Endif
		
		nRecno2		:= Recno()    
	
		// Calculo dos saldos
		aSaldoAnt 	:= SldCmpEnt(cEntid1,cEntid2,dDataIni,cMoeda,cSaldos,nOrder,cHeader,cAlias,cFiltroEnt,cCodFilEnt,lImpAntLP,dDataLP)
		aSaldoAtu 	:= SldCmpEnt(cEntid1,cEntid2,dDataFim,cMoeda,cSaldos,nOrder,cHeader,cAlias,cFiltroEnt,cCodFilEnt,lImpAntLP,dDataLP)
        		
		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
		nSldAnt		:= nSaldoAntC - nSaldoAntD
	
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5]         
		nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
		nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
		nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC
	    If nDivide > 1
			nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
			nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
		EndIf
		
		nMovimento	:= nSaldoCrd-nSaldoDeb
		
		If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			dbSelectArea(cCadAlias2)
			dbSkip()
			Loop
		EndIf		
		
		
		If lVlrZerado .And.  (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0)  .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 

			If CtbExDtFim(cCadAlias1) 
				If !Empty(&((cCadAlias1)+"->"+(cCadAlias1)+"_DTEXSF")) .And. (dtos(dDataIni) > DTOS(&((cCadAlias1)+"->"+(cCadAlias1)+"_DTEXSF")))					
					dbSelectArea(cCadAlias1)
					dbSkip()
					Loop													
				EndIf			
			EndIf               			
				
				
			If CtbExDtFim(cCadAlias2) 
				If !Empty(&((cCadAlias2)+"->"+(cCadAlias2)+"_DTEXSF")) .And. (dtos(dDataIni) > DTOS(&((cCadAlias2)+"->"+(cCadAlias2)+"_DTEXSF")))					
					dbSelectArea(cCadAlias2)
					dbSkip()
					Loop													
				EndIf			
			EndIf               				
		EndIf    

		cSeek	:= cEntid1+cEntid2
			
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(cSeek)
			dbAppend()   
			Replace ENTID1   	With cEntid1
			Replace DESCENT1	With cDesc1
			Replace TIPOENT1	With cClasse1
			Replace ENTSUP1		With cEntSup1
			Replace ENTRES1		With cEntRes1
			Replace ENTID2		With cEntid2
			Replace DESCENT2	With cDesc2
			Replace TIPOENT2 	With cClasse2
			Replace ENTSUP2		With cEntsup2
			Replace ENTRES2		With cEntRes2			
		EndIf           
		
	    If nDivide > 1
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
			
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont	
		EndIf	
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace SALDOANT 	With aSaldoAnt[6]		// Saldo anterior
		Replace SALDOANTDB	With aSaldoAnt[7]		// Saldo anterior debito	
		Replace SALDOANTCR	With aSaldoAnt[8]		// Saldo anterior credito	
		Replace SALDOATU 	With aSaldoAtu[1]		// Saldo Atual           
		Replace SALDOATUDB	With aSaldoatu[4]		// Saldo Atual debito
		Replace SALDOATUCR	With aSaldoAtu[5]		// saldo atual credito
	
		Replace  SALDODEB	With nSaldoDeb				// Saldo Debito
		Replace  SALDOCRD	With nSaldoCrd				// Saldo Credito
	
		If !lNImpMov
			Replace MOVIMENTO With SALDOCRD-SALDODEB
		Endif
		
		dbSelectArea(cCadAlias2)
		dbGoto(nRecno2)
		dbSkip()
	Enddo 
	dbSelectArea(cCadAlias1)
	dbGoto(nRecno1)
	dbSkip()
EndDo
	
// Grava sinteticas
dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
dbGoTop()  

While!Eof()                                 
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)
	  	EndIf
	EndIf
	nSaldoAnt	:= SALDOANT
	nSaldoAtu	:= SALDOATU
	nSaldoDeb	:= SALDODEB
	nSaldoCrd	:= SALDOCRD   
	nMovimento	:= MOVIMENTO
	nSaldoAntD	:= SALDOANTDB
	nSaldoAntC	:= SALDOANTCR	
	nSaldoAtuD	:= SALDOATUDB
	nsaldoAtuC	:= SALDOATUCR

	nRegTmp := Recno()  
	
	dbSelectArea(cCadAlias2)
	dbSetOrder(1)      
	If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias2)
	EndIf		
	MsSeek(xFilial(cCadAlias2)+ cArqTmp->ENTSUP2)
		
	While !Eof() .And. &(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial()

		cEntid1	 	:= cArqTmp->ENTID1
		cDesc1	 	:= cArqTmp->DESCENT1
		cTipoEnt1   := cArqtmp->TIPOENT1    
		cEntSup1	:= cArqtmp->ENTSUP1
		cEntRes1	:= cArqTmp->ENTRES1
		cEntSup2 	:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2)								
		cTipoEnt2	:= &(cCadAlias2+"->"+cCadAlias2+"_CLASSE")										
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cDesc2		:= &(cDescEnt2+cMoeda)			        
		cEntRes2	:= &(cCadAlias2+"->"+cCadAlias2+"_RES")										
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada
			cDesc2	:= &(cDescEnt2+"01")
		Endif		

		cSeek 		:= cEntid1+cEntSup2   
		
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			dbAppend()
			Replace ENTID1  	With cEntid1
			Replace DESCENT1	With cDesc1
			Replace TIPOENT1	With cTipoEnt1
			Replace ENTSUP1 	With cEntSup1
			Replace ENTRES1		With cEntRes1
			Replace ENTID2 		With cEntSup2
			Replace DESCENT2	With cDesc2
			Replace TIPOENT2 	With cTipoEnt2
			Replace ENTSUP2		With cEntSup2
			Replace ENTRES2		With cEntRes2
		EndIf    
		
		Replace	 SALDOANT 	With SALDOANT + nSaldoAnt
		Replace  SALDOANTDB With SALDOANTDB + nSaldoAntD
		Replace  SALDOANTCR	With SALDOANTCR + nSaldoAntC		
		Replace  SALDOATU 	With SALDOATU + nSaldoAtu
		Replace  SALDOATUDB	With SALDOATUDB	+ nSaldoAtuD
		Replace  SALDOATUCR	With SALDOATUCR + nsaldoAtuC		
		Replace  SALDODEB	With SALDODEB + nSaldoDeb
		Replace  SALDOCRD 	With SALDOCRD + nSaldoCrd
		If !lNImpMov
			Replace MOVIMENTO With MOVIMENTO + nMovimento
		Endif
   		
		dbSelectArea(cCadAlias2)
		If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias2)
			Exit                     						
		EndIf		

		dbSelectArea(cCadAlias2)
		MsSeek(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo
RestArea(aSaveArea)

Return				

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbPlGerCm ³Autor  ³ Simone Mie Sato       ³ Data ³ 06.11.02 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Plano Gerencial para Comparativos                           			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTBPlGerCm(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                     	               		 ³±±
±±³          ³ oText 	= Objeto oText                      	                	 ³±±
±±³          ³ oDlg  	= Objeto oDlg                       	                	 ³±±
±±³          ³ lEnd 	 = Acao do CodeBlock                 	                	 ³±±
±±³          ³ dDataIni  = Data Inicial                      	                	 ³±±
±±³          ³ dDataFim = Data Final                     	                 		 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±³          ³ aSetOfBook	= Array aSetOfBook             	                 		 ³±±
±±³          ³ cAlias    	= Alias a ser utilizado        	                 		 ³±±
±±³          ³ cIdent    	= Identficador                 	                 		 ³±±
±±³          ³ lImpAntLP	= Define se ira considerar apuracao de lucros/perdas	 ³±±
±±³          ³ dDataLP  	= Data de apuracao de lucros/perdas a ser considerado 	 ³±±
±±³          ³ lVlrZerado	= Define se ira imprimir os valores zerados.           	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbPlGerCm(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook,;
					cAlias,cIdent,lImpAntLP,dDataLP,lVlrZerado,lFiliais,aFiliais,;
					lMeses,aMeses,lImpSint,cTpVlr,lPainel,aResult,cSldPainel,lValMed,lSalAcum)

Local aSaveArea := GetArea()
Local aSaldoAnt	
Local aSaldoAtu
Local nMeter	:= 0

Local cConta
Local cCodNor
Local cNormal
Local cContaSup
Local cDesc
Local cPlanGer := aSetOfBook[5]
Local cContaZZZ	:= Repl("Z",Len(Criavar("CT1_CONTA")))
Local cCustoZZZ := Repl("Z",Len(Criavar("CTT_CUSTO")))
Local cItemZZZ	:= Repl("Z",Len(Criavar("CTD_ITEM")))
Local cClVlZZZ	:= Repl("Z",Len(Criavar("CTH_CLVL")))
Local cContaIni	:= Space(Len(Criavar("CT1_CONTA")))
Local cContaFim	:= cContaZZZ
Local cCustoIni	:= Space(Len(Criavar("CTT_CUSTO")))
Local cCustoFim	:= cCustoZZZ
Local cItemIni	:= Space(Len(Criavar("CTD_ITEM")))
Local cItemFim	:= cItemZZZ
Local cClvlIni	:= Space(Len(Criavar("CTH_CLVL")))
Local cClVlFim	:= cClVlZZZ
Local cTpSaldo

Local lConta 	:= .F.
Local lCusto	:= .F.
Local lItem		:= .F.
Local lClasse	:= .F.

Local nReg
Local nFator	 := 1
Local nVezes	:= 0	
Local nSaldoAnt := 0
Local nSaldoDeb := 0
Local nSaldoCrd := 0
Local nSaldoAtu := 0		// Saldo ate a data final
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nSaldoAtuC:= 0
Local nPos		:= 0 
Local nTotal	:= 0 

Local aColunas	:= {}
Local nSomaCols := 0
Local nScanEntid
Local nNaoValor	:= 0
Local nTotVezes	:=0          
Local aAreaCTS:={}
Local aFator:={}
Local nA:=1
Local nValAtu:= 0
cAlias		:= Iif(cAlias == Nil,"",cAlias)
cIdent		:= Iif(cIdent == Nil,"",cIdent)
lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)

Private	 aSldEnt	:= {}

DEFAULT lImpSint	:= .T.
DEFAULT cTpVlr		:= "M"
DEFAULT lValMed		:=.F.
DEFAULT lSalAcum	:=.F.
DEFAULT lPainel		:= .F.
DEFAULT cSldPainel	:= "1"
DEFAULT aResult		:= {}

If lFiliais == Nil .or. aFiliais == Nil
	aFiliais := {cFilAnt}
EndIf
		
If lMeses == Nil .or. aMeses == Nil
	aMeses := { {"01",dDataIni,dDataFim} }
EndIf

If lMeses	//Se for Comparativo por Mes
	nTotVezes 	:= Len(aMeses)
ElseIf lFiliais
	nTotVezes	:= Len(aFiliais)
EndIf

//Alimentar a matriz aColunas		
For nVezes	:= 1 to nTotVezes
	Aadd(aColunas, 0)               				
Next

If lPainel .AND. nTotVezes > 0
	For nVezes := 1 To nTotVezes + 3
		aAdd( aResult, {} )	//	1 elemento para o Codigo da Entidade Gerencial, mais;
							//	1 elemento para a Descricao da Entidade Gerencial, mais;
							//	1 elemento para identificar se e Sintetica(.T.) ou nao(.F.), mais;
							//	um elemento para cada periodo do calendario.
	Next
	nNaoValor := 3	//	Ultimo elemento de aResult antes de comecarem os valores
EndIf

dbSelectArea("CTS")
If ValType(oMeter) == "O"
	oMeter:SetTotal(CTS->(RecCount()))
	oMeter:Set(0)
EndIf
dbSetOrder(1)

MsSeek(xFilial()+cPlanGer,.T.)

While !Eof() .And. 	CTS->CTS_FILIAL == xFilial() .And.;
					CTS->CTS_CODPLA == cPlanGer
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"					
	   		oMeter:Set(nMeter)				
		EndIf
	EndIf

	If CTS->CTS_CLASSE == "1" .And. (!CTS->CTS_IDENT $ "56") .and. !(CTS->CTS_IDENT == "3" .and. LEFT(CTS->CTS_DESCCG,1) == "-")
		dbSkip()
		Loop
	EndIf

	// Recarrega variáveis
	lConta 	:= .F.
	lCusto	:= .F.
	lItem	:= .F.
	lClasse	:= .F.

	// Grava conta analitica
	cConta 	:= CTS->CTS_CONTAG
	cDesc	:= CTS->CTS_DESCCG
	cOrdem	:= CTS->CTS_ORDEM

	nSaldoAnt 	:= 0	// Zero as variaveis para acumular
	nSaldoDeb 	:= 0
	nSaldoCrd 	:= 0

	nSaldoAtu 	:= 0
	nSaldoAntD	:= 0
	nSaldoAntC	:= 0
	nSaldoAtuD	:= 0
	nSaldoAtuC	:= 0

	dbSelectArea("CTS")
	dbSetOrder(1)

	nSomaCols := 0
	While !Eof() .And. CTS->CTS_FILIAL == xFilial() .And.;
						CTS->CTS_CODPLA == cPlanGer  .And. CTS->CTS_ORDEM	== cOrdem

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o tipo de saldo informado no CTS for o caracter *    ³
		//³assumir que o tipo de saldo eh o informado no parametro.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTpSaldo := Alltrim( CTS->CTS_TPSALD )
		
		If ( cTpSaldo == "*" .And. cSldPainel <> "*" )
			cTpSaldo := cSldPainel
		ElseIf ( cTpSaldo <> "*" .And. cSldPainel <> "*" ) .And.  cTpSaldo <> cSldPainel
			nReg := Recno()
			dbSkip()
			Loop
		EndIf

		aSaldoAnt	:= { 0, 0, 0, 0, 0, 0, 0, 0 }
		aSaldoAtu	:= { 0, 0, 0, 0, 0, 0, 0, 0 }

		// Recarrega variáveis
		lConta 	:= .F.
		lCusto	:= .F.
		lItem	:= .F.
		lClasse	:= .F.
		If !Empty(CTS->CTS_CTHINI)	.Or. !Empty(CTS->CTS_CTHFIM)		// Saldo a partir da classe
			lClasse := .T.
			cClVlIni	:= CTS->CTS_CTHINI
			cClVlFim	:= CTS->CTS_CTHFIM
		Else
			cClVlIni	:= ""
			cClVlFim	:= cClVlZZZ
		EndIf
		If !Empty(CTS->CTS_CTDINI) .Or. !Empty(CTS->CTS_CTDFIM)	// Saldo a partir do Item
			lItem := .T.
			cItemIni	:= CTS->CTS_CTDINI
			cItemFim	:= CTS->CTS_CTDFIM			
		Else
			cItemIni	:= ""
			cItemFim	:= cItemZZZ
		EndIf
		If !Empty(CTS->CTS_CTTINI) .Or. !Empty(CTS->CTS_CTTFIM)	// Saldo a partir do C.Custo
			lCusto := .T.
			cCustoIni	:= CTS->CTS_CTTINI
			cCustoFim	:= CTS->CTS_CTTFIM
		Else
			cCustoIni	:= ""
			cCustoFim	:= cCustoZZZ
		EndIf
		If !Empty(CTS->CTS_CT1INI) .Or. !Empty(CTS->CTS_CT1FIM)	// Saldo a partir da Conta
			lConta := .T.
			cContaIni	:= CTS->CTS_CT1INI
			cContaFim	:= CTS->CTS_CT1FIM
		Else
			cContaIni	:= ""
			cContaFim	:= cContaZZZ
		EndIf		

		For nVezes := 1 to nTotVezes
			aSaldoAnt	:= { 0, 0, 0, 0, 0, 0, 0, 0 }
			aSaldoAtu	:= { 0, 0, 0, 0, 0, 0, 0, 0 }
		
			If lClasse          
				If lMeses
					aSaldoAnt := SaldTotCTI(cClVlIni,cClVlFim,cItemIni,;
											cItemFim,cCustoIni,cCustoFim,cContaIni,;
											cContaFim,aMeses[nVezes][2],cMoeda,cTpSaldo,aSelFil,,,,lImpAntLP,dDataLP)
									
					aSaldoAtu := SaldTotCTI(cClVlIni,cClVlFim,cItemIni,;
											cItemFim,cCustoIni,cCustoFim,cContaIni,;
											cContaFim,aMeses[nVezes][3],cMoeda,cTpSaldo,aSelFil,,,,lImpAntLP,dDataLP)
				EndIf
				If lFiliais
					aSaldoAnt := SaldTotCTI(cClVlIni,cClVlFim,cItemIni,;
											cItemFim,cCustoIni,cCustoFim,cContaIni,;
											cContaFim,dDataIni,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
									
					aSaldoAtu := SaldTotCTI(cClVlIni,cClVlFim,cItemIni,;
											cItemFim,cCustoIni,cCustoFim,cContaIni,;
											cContaFim,dDataFim,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
				EndIf
			ElseIf lItem
				If lMeses		
					aSaldoAnt := SaldTotCT4(cItemIni,cItemFim,cCustoIni,;
											cCustoFim,cContaIni,cContaFim,;
											aMeses[nVezes][2],cMoeda,cTpSaldo,,,,,lImpAntLP,dDataLP)
									
					aSaldoAtu := SaldTotCT4(cItemIni,cItemFim,cCustoIni,;
											cCustoFim,cContaIni,cContaFim,;
											aMeses[nVezes][3],cMoeda,cTpSaldo,,,,,lImpAntLP,dDataLP)
				Endif
				
				If lFiliais
					aSaldoAnt := SaldTotCT4(cItemIni,cItemFim,cCustoIni,;
											cCustoFim,cContaIni,cContaFim,;
											dDataIni,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
									
					aSaldoAtu := SaldTotCT4(cItemIni,cItemFim,cCustoIni,;
											cCustoFim,cContaIni,cContaFim,;
											dDataFim,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
				
				EndIf
			ElseIf lCusto    
				If lMeses			
					aSaldoAnt := SaldTotCT3(cCustoIni,cCustoFim,cContaIni,;
											cContaFim,aMeses[nVezes][2],cMoeda,cTpSaldo,,,,,lImpAntLP,dDataLP)
					aSaldoAtu := SaldTotCT3(cCustoIni,cCustoFim,cContaIni,;
											cContaFim,aMeses[nVezes][3],cMoeda,cTpSaldo,,,,,lImpAntLP,dDataLP)
				EndIf
				
				If lFiliais
					aSaldoAnt := SaldTotCT3(cCustoIni,cCustoFim,cContaIni,;
											cContaFim,dDataIni,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
					aSaldoAtu := SaldTotCT3(cCustoIni,cCustoFim,cContaIni,;
											cContaFim,dDataFim,cMoeda,cTpSaldo,aFiliais[nVezes],,,,lImpAntLP,dDataLP)
				
				EndIf
			ElseIf lConta
				If lMeses
					aSaldoAnt := SaldTotCT7(cContaIni,cContaFim,aMeses[nVezes][2],cMoeda,cTpSaldo,lImpAntLP,dDataLP)
					aSaldoAtu := SaldTotCT7(cContaIni,cContaFim,aMeses[nVezes][3],cMoeda,cTpSaldo,lImpAntLP,dDataLP)
				Endif
				
				If lFiliais
					aSaldoAnt := SaldTotCT7(cContaIni,cContaFim,dDataIni,cMoeda,cTpSaldo,lImpAntLP,dDataLP,aFiliais[nVezes])
					aSaldoAtu := SaldTotCT7(cContaIni,cContaFim,dDataFim,cMoeda,cTpSaldo,lImpAntLP,dDataLP,aFiliais[nVezes])				
				EndIf
			EndIf	

			If aSetOfBook[9] > 1	// Divisao por fator
				For nPos := 1 To Len(aSaldoAnt)
					aSaldoAnt[nPos] := Round(NoRound((aSaldoAnt[nPos]/aSetOfBook[9]),3),2)
				Next
				For nPos := 1 To Len(aSaldoAtu)
					aSaldoAtu[nPos] := Round(NoRound((aSaldoAtu[nPos]/aSetOfBook[9]),3),2)
				Next
			Endif
			If ! Empty(CTS->CTS_FORMUL) .And. Left(CTS->CTS_FORMUL, 7) = "ROTINA="
				nFator := &(Subs(CTS->CTS_FORMUL, 8))
				For nPos := 1 To Len(aSaldoAnt)
					aSaldoAnt[nPos] *= nFator
				Next
				For nPos := 1 To Len(aSaldoAtu)
					aSaldoAtu[nPos] *= nFator
				Next
			Endif
			
			// Calculos com os Fatores
			If (CTS->CTS_IDENT = "1" .Or. CTS->CTS_IDENT = "2")	// Soma / Subtrai
				If CTS->CTS_IDENT = "1"				// Somo os saldos
					nSaldoAnt 	+= aSaldoAnt[6]		// Saldo Anterior
					nSaldoAtu 	+= aSaldoAtu[1]		// Saldo Atual
				
					nSaldoAntD 	+= aSaldoAnt[7]
					nSaldoAntC 	+= aSaldoAnt[8]
		
					nSaldoAtuD 	+= aSaldoAtu[4]
					nSaldoAtuC 	+= aSaldoAtu[5] 
		
					nSaldoDeb  	:= (nSaldoAtuD - nSaldoAntD)
					nSaldoCrd  	:= (nSaldoAtuC - nSaldoAntC)
				
				ElseIf CTS->CTS_IDENT = "2"			// Subtraio os saldos
					nSaldoAnt 	-= aSaldoAnt[6]		// Saldo Anterior
					nSaldoAtu 	-= aSaldoAtu[1]		// Saldo Atual
				
					nSaldoAntD 	-= aSaldoAnt[7]
					nSaldoAntC 	-= aSaldoAnt[8]
		
					nSaldoAtuD 	-= aSaldoAtu[4]
					nSaldoAtuC 	-= aSaldoAtu[5] 
		
					nSaldoDeb  	:= (nSaldoAtuD - nSaldoAntD)
					nSaldoCrd  	:= (nSaldoAtuC - nSaldoAntC)
							
				EndIf
			EndIf  
			
			If lValMed
				If cTpVlr == 'M'
					aColunas[nVezes] += (nSaldoCrd+nSaldoDeb) /2
				ElseIf cTpVlr == 'S'
					aColunas[nVezes] += (nSaldoAtuC+nSaldoAtuD)	
				ElseIf cTpVlr == 'P'
					aColunas[nVezes] +=  (nSaldoAnt + nSaldoAtu)/2
				
				EndIf
			Else
				If cTpVlr == 'M'
					aColunas[nVezes] += (nSaldoCrd-nSaldoDeb)
				ElseIf cTpVlr == 'S'
					aColunas[nVezes] += (nSaldoAtuC-nSaldoAtuD)
				ElseIf cTpVlr == 'F'
					aColunas[nVezes] += nSaldoAtu
				ElseIf cTpVlr == 'I'
					aColunas[nVezes] += nSaldoAnt
				ElseIf cTpVlr == 'P'
					aColunas[nVezes] +=  (nSaldoAnt + nSaldoAtu)/2			
				EndIf
            EndIf
			nSaldoAtuD	:= 0
			nSaldoAntD	:= 0
			nSaldoAtuC	:= 0
			nSaldoAntC	:= 0
			nSaldoAnt	:= 0
			nSaldoAtu	:= 0
			nSaldoCrd	:= 0
			nSaldoDeb	:= 0
        Next
		dbSelectArea("CTS")
		dbSetOrder(1)  
		nReg := Recno()
		dbSkip()
	Enddo
	
	dbSelectArea("CTS")
	dbSetOrder(2)
	dbGoTo(nReg)
	cCodNor := CTS->CTS_NORMAL

	If !lVlrZerado
		For nVezes	:= 1 to  nTotVezes
			nSomaCols += aColunas[nVezes]			/// SOMA OS PERIODOS PARA VER SE O TOTAL É ZERO
		Next
		If nSomaCols == 0
	   		aColunas	:= {}
			For nVezes	:= 1 to nTotVezes
				Aadd(aColunas, 0)               				
			Next			
			dbSelectArea("CTS")						/// RETIRADO DELETE POIS SO GRAVA NO TMP SE TIVER VALOR
			dbSetOrder(1)
			dbGoTo(nReg)
			dbSkip()
   			Loop
   		EndIf
    EndIf	

	If !lPainel
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(cConta)
			dbAppend()                    
			Replace CONTA 		With cConta
			Replace DESCCTA    	With cDesc
			Replace CTASUP    	With CTS->CTS_CTASUP
			Replace TIPOCONTA 	With CTS->CTS_CLASSE
			Replace NORMAL    	With CTS->CTS_NORMAL
			Replace ORDEM		With CTS->CTS_ORDEM
			Replace IDENTIFI	With CTS->CTS_IDENT
			Replace COLVISAO	With CTS->CTS_COLUNA

			If CTS->( FieldPos( "CTS_TOTVIS" ) ) > 0
				Replace TOTVIS 		With CTS->CTS_TOTVIS
			EndIf
	
			If CTS->( FieldPos( "CTS_VISENT" ) ) > 0
				Replace VISENT 		With CTS->CTS_VISENT
			EndIf
	
			If CTS->( FieldPos( "CTS_SLDENT" ) ) > 0
				Replace SLDENT 		With CTS->CTS_SLDENT
			EndIf
	
			If CTS->( FieldPos( "CTS_FATSLD" ) ) > 0
				Replace FATSLD 		With CTS->CTS_FATSLD
			EndIf

		EndIf

		dbSelectArea("cArqTmp")
		If lSalAcum
			Replace &("COLUNA"+Alltrim(Str(1,2))) With aColunas[1]
		    nValAtu:= aColunas[1]
		    For nVezes	:= 2 to  nTotVezes
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With nValAtu + aColunas[nVezes]
				nValAtu:= nValAtu + aColunas[nVezes]
	   	   		aColunas[nVezes]:= nValAtu
	   		Next
	    Else
	    	For nVezes	:= 1 to  nTotVezes
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With  aColunas[nVezes]
	   		Next
		EndIf
	Else
		nScanEntid := Ascan( aResult[1],cConta )
		// Se for uma nova Entidade Gerencial
		If nScanEntid == 0
			Aadd( aResult[1], cConta	)
			Aadd( aResult[2], cDesc		)
			Aadd( aResult[3], (CTS->CTS_CLASSE == "1") )
			For nVezes	:= 1 to nTotVezes
				Aadd( aResult[nVezes+nNaoValor],aColunas[nVezes] )
			Next
		Else
			For nVezes	:= 1 to nTotVezes
				aResult[nVezes+nNaoValor,nScanEntid] := aColunas[nVezes]
			Next
		EndIf
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz uma copia do array aResult para tratamento na funcao³
	//³GetSldEnt                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSldEnt := aClone( aResult )

	// Tratamentos utilizando formula
	If Left(CTS->CTS_FORMUL, 6) = "TEXTO="		// Adiciona texto a descricao
		Replace ("cArqTmp")->DESCCTA With 	AllTrim(("cArqTmp")->DESCCTA) + Space(1) +;
											&(Subs(CTS->CTS_FORMUL, 7))
	Endif

	If Left(CTS->CTS_FORMUL, 7) = "ROTINA="
		nFator := &(Subs(CTS->CTS_FORMUL, 8))
	Endif

	If !lPainel
		If Left(CTS->CTS_FORMUL, 9) = "ENTIDADE="
			nFator := GetSldEnt( substr( CTS->CTS_FORMUL, 10 ) /* cEntidade */,;
			                     /* cCodVis */,;
			                     /* cOrdVis */,;
			                     0 /* nTpSaldo 0->RETORNA ARRAY */,;
			                     /* cArqTmp */;
			                   )
			For nVezes	:= 1 to  nTotVezes
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With nFator
			Next
		Endif
	
		If Left(CTS->CTS_FORMUL, 9) = "VARIACAO="
			nFator := GetSldEnt( substr( CTS->CTS_FORMUL, 10 ),,,9)
			For nVezes	:= 1 to  nTotVezes
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With nFator
			Next
		Endif

		If Left(CTS->CTS_FORMUL,6 )= "SALDO="
			nFator := &(Subs(CTS->CTS_FORMUL, 7))
			For nVezes	:= 1 to  nTotVezes
				Replace &("COLUNA"+Alltrim(Str(nVezes,2))) With nFator
			Next
		Endif
	EndIf
	    
	dbSelectArea("CTS")               
	If ValType(oMeter) == "O"
		oMeter:SetTotal(CTS->(RecCount()))
		oMeter:Set(0)
	EndIf
	dbSetOrder(2)         
	
	If lImpSint
		// Grava contas sinteticas
		If !Empty(CTS->CTS_CTASUP)
			While !Eof() .And. 	CTS->CTS_FILIAL == xFilial() .And. ;
									CTS->CTS_CODPLAN == cPlanGer
				nMeter++
				If nMeter%1000 = 0
					If ValType(oMeter) == "O"	
				    	oMeter:Set(nMeter)				
	   	    		EndIf
   	    		EndIf
				cContaSup 	:= CTS->CTS_CTASUP
				
				dbSelectArea("CTS")
				dbSetOrder(2)
				If MsSeek(xFilial()+cPlanGer+cContaSup)
					cDesc 	:= CTS->CTS_DESCCG
					cNormal := CTS->CTS_NORMAL
				Else
					cNormal	:= cCodNor	
				EndIf
            
				If !lPainel
					dbSelectArea("cArqTmp")
					dbSetOrder(1)
					If !MsSeek(cContaSup)
						dbAppend() 
						Replace CONTA	With cContaSup
						Replace DESCCTA With cDesc		
						Replace CTASUP    	With CTS->CTS_CTASUP
						Replace TIPOCONTA	With CTS->CTS_CLASSE
						Replace NORMAL   	With CTS->CTS_NORMAL
						Replace ORDEM		With CTS->CTS_ORDEM
						Replace IDENTIFI	With CTS->CTS_IDENT
						Replace COLVISAO	With CTS->CTS_COLUNA

						If CTS->( FieldPos( "CTS_TOTVIS" ) ) > 0
							Replace TOTVIS 		With CTS->CTS_TOTVIS
						EndIf
				
						If CTS->( FieldPos( "CTS_VISENT" ) ) > 0
							Replace VISENT 		With CTS->CTS_VISENT
						EndIf
				
						If CTS->( FieldPos( "CTS_SLDENT" ) ) > 0
							Replace SLDENT 		With CTS->CTS_SLDENT
						EndIf
				
						If CTS->( FieldPos( "CTS_FATSLD" ) ) > 0
							Replace FATSLD 		With CTS->CTS_FATSLD
						EndIf

						aAreaCTS:=CTS->(GetArea())
						While CTS->(!EOF()) .AND. xFilial("CTS")+cPlanGer+cContaSup ==  CTS->CTS_FILIAL+CTS->CTS_CODPLAN +CTS->CTS_CONTAG
						
							If Left(CTS->CTS_FORMUL, 7) == "ROTINA="
								nFatorS := &(Subs(CTS->CTS_FORMUL, 8))
								Aadd(aFator,{Recno(),nFatorS," ",.F.,0})
						    ElseIf Left(CTS->CTS_FORMUL, 6) = "TEXTO="		// Adiciona texto a descricao
								Aadd(aFator,{Recno(),1,Alltrim(&(Subs(CTS->CTS_FORMUL, 7))),.F.,0 })
							ElseIf Left(CTS->CTS_FORMUL,6 ) == "SALDO="
								nFatorS := &(Subs(CTS->CTS_FORMUL, 7))
								Aadd(aFator,{Recno(),1," ",.T.,nFatorS})
							
							EndIf
									
							CTS->(Dbskip())
						EndDo							
						CTS->(RestArea(aAreaCTS))
					EndIf                                             

					For nVezes	:= 1 to nTotVezes
						&("COLUNA"+Alltrim(Str(nVezes,2))) += aColunas[nVezes]
					Next
	                 // Manipulacao da conta sintetica
	
	                If Left(CTS->CTS_FORMUL, 6) = "TEXTO="		// Adiciona texto a descricao
		   				Replace ("cArqTmp")->DESCCTA With 	AllTrim(("cArqTmp")->DESCCTA) + Space(1) +;
												&(Subs(CTS->CTS_FORMUL, 7))
	   				Endif
					
									
					dbSelectArea("CTS")
					If !Eof() .And. Empty(CTS->CTS_CTASUP)
						dbSelectArea("cArqTmp")
						Replace NIVEL1 With .T.
						dbSelectArea("CTS")
						Exit
					EndIf

				Else				
					// Se for uma nova Entidade Gerencial
					nScanEntid := Ascan( aResult[1],cContaSup )
					If nScanEntid == 0
						Aadd( aResult[1], cContaSup	)
						Aadd( aResult[2], cDesc		)
						Aadd( aResult[3], (!CTS->(EOF()) .and. CTS->CTS_CLASSE == "1") )
						For nVezes	:= 1 to nTotVezes
							Aadd( aResult[nVezes+nNaoValor],aColunas[nVezes] )
						Next
					Else
						For nVezes	:= 1 to nTotVezes
							aResult[nVezes+nNaoValor,nScanEntid] += aColunas[nVezes]
						Next
					EndIf

					If !Eof() .And. Empty(CTS->CTS_CTASUP)
						Exit
					EndIf
		    	EndIf
			EndDo
		EndIf
	EndIf

	aColunas	:= {}
	
	//Alimentar a matriz aColunas		
	For nVezes	:= 1 to nTotVezes
		Aadd(aColunas, 0)               				
	Next
	
	dbSelectArea("CTS")
	dbSetOrder(1)
	dbGoTo(nReg)
	dbSkip()

EndDo

If !lPainel
	dbSelectArea("cArqTmp")
	If Len(aFator) >0
		For nA:=1 To Len(aFator)
			Dbgoto(aFator[Na][1])
			RecLock( "cArqTmp", .f. )
			For nVezes	:= 1 to nTotVezes
			  &("COLUNA"+Alltrim(Str(nVezes,2))) := &("COLUNA"+Alltrim(Str(nVezes,2))) * aFator[Na][2]
			Next
			If aFator[Na][4]
			 	&("COLUNA"+Alltrim(Str(nVezes,2))) := aFator[Na][5]
			EndIf
			Replace DESCCTA With Alltrim(DESCCTA)+" "+Alltrim(aFator[Na][3])		
			
	        MsUnlock()      
		Next
	EndIf		
EndIf

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT3BlnQry ºAutor  ³Simone Mie Sato     º Data ³  26/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Centro de Custo                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT3BlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,	cMoeda,;
					cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT3_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local cQryFil	:= ""
Local cCT3TmpFil

DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryFil := " CT3_FILIAL " + GetRngFil( aSelFil, "CT3", .T., @cCT3TmpFil )   
aAdd(aTmpFil, cCT3TmpFil)

cQuery := " SELECT CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_DESC01 DESCCTA,  	"
cQuery += " 	CT1_CTASUP SUPERIOR, CTT_RES CCRES, CT1_GRUPO GRUPO, CTT_DESC01 DESCCC, CT1_CLASSE TIPOCONTA,CTT_CLASSE TIPOCC,  	"
If CtbExDtFim("CT1") 
	cQuery += "     CT1_DTEXSF CT1DTEXSF, " 
EndIf
If CtbExDtFim("CTT") 
	cQuery += "     CTT_DTEXSF CTTDTEXSF, "
EndIf
cQuery += " 	CTT_CCSUP CCSUP,  "
////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		
cQuery += " 	(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTDB, "
If lImpAntLP
	cQuery += " 	(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT3_CONTA "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT3.D_E_L_E_T_ = '')  SLDLPANTDB, "  
EndIf
cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 	(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT3_CONTA "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"	
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "          
EndIf

cQuery += " 		(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA      = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD     = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA  = CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT3_CONTA "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 

	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT3_CONTA "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') MOVLPCRD, "
EndIf

cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOCRD "
cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTT")+" ARQ2 "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ2.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ2.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CENTRO DE CUSTO DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "
    
If !lVlrZerado .And. !lImpAntLP
	cQuery += " 	AND ((SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '')<>0) "		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

If CtbExDtFim("CT1") 
	TCSetField("TRBTMP","CT1DTEXSF","D",8,0)	
EndIf

If CtbExDtFim("CTT") 
	TCSetField("TRBTMP","CTTDTEXSF","D",8,0)	
EndIf

If lImpAntLP
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT3BlnQryCºAutor  ³Renato F. Campos    º Data ³  04/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Centro de Custo                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT3BlnQryC(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCustoIni,cCustoFim,cMoeda,;
					cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)

//+------------------------------------------------------------------------------+
//|A motangem da query está divida em partes: a filtragem, a query principal,    |
//|os where's padrões do CT3 e CT7 e a composição das subquerys do FROM          | 
//|                                                                              |
//|Foi utilizada uma nova função de contatenação e montagem do where:SqlAddWhere.|
//|Essa função irá efetuar a montagem do where sem que o programador se preocupe |
//|com os espaços e com os AND´s. A Função se encontra no fonte ADMXFUN.PRW      |
//+------------------------------------------------------------------------------+

Local cQuery  := ''
Local cFrom1  := ''
Local cFrom2  := ''
Local cFrom3  := ''
Local cFrom4  := ''
Local cWhere  := ''
Local cWhrCT3 := '' 
Local cWhrCt7 := ''
Local cTipoDB	:= Alltrim(Upper(TCGetDB()))
Local cIsNull  := ""
Local cQryFilCT3	:= ""
Local cQryFilCT7	:= ""

Local nStr    := 0
Local aTamVlr := TAMSX3("CT7_DEBITO")
Local aAreaQry := GetArea()
Local cTmpCT3Fil
Local cTmpCT7Fil
DEFAULT aSelFil	:= {}
DEFAULT lTodasFil := .F.
DEFAULT aTmpFil	:= {}

//+-----------------------------------------------------------------------+
//| Avalia qual expressao IsNull a rotina irá usar                        |
//+-----------------------------------------------------------------------+

If ("INFORMIX" $ cTipoDB) .Or. ("ORACLE"   $ cTipoDB)
	cIsNull  := " NVL ( CAMPO , 0 ) " 
ElseIf ("DB2" $ cTipoDB)  .Or. ("POSTGRES"   $ cTipoDB) 
	cIsNull := " COALESCE ( CAMPO , 0 ) "
Else
	cIsNull := " IsNull ( CAMPO , 0 )  "
EndIf

//+-----------------------------------------------------------------------+
//| QUERY PRINCIPAL                                                       |
//+-----------------------------------------------------------------------+
cQuery := "SELECT QRY1.CONTA     AS CONTA"+ CRLF 
cQuery +=      ", QRY1.CUSTO     AS CUSTO"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SALDOANTDB ),2) AS SALDOANTDB"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SLDLPANTDB ),2) AS SLDLPANTDB"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SALDOANTCR ),2) AS SALDOANTCR"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SLDLPANTCR ),2) AS SLDLPANTCR"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SALDODEB   ),2) AS SALDODEB"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.MOVLPDEB   ),2) AS MOVLPDEB"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.SALDOCRD   ),2) AS SALDOCRD"+ CRLF 
cQuery +=      ", ROUND(SUM( QRY1.MOVLPCRD   ),2) AS MOVLPCRD"+ CRLF 
cQuery +=      ", CT1.CT1_NORMAL AS NORMAL"+ CRLF 
cQuery +=      ", CT1_RES        AS CTARES"+ CRLF 
cQuery +=      ", CT1_DESC01     AS DESCCTA"+ CRLF 
cQuery +=      ", CT1_CTASUP     AS SUPERIOR"+ CRLF 
cQuery +=      ", CTT_RES        AS CCRES"+ CRLF 
cQuery +=      ", CT1_GRUPO      AS GRUPO"+ CRLF 
cQuery +=      ", CTT_DESC01     AS DESCCC"+ CRLF 
cQuery +=      ", CT1_CLASSE     AS TIPOCONTA"+ CRLF 
cQuery +=      ", CTT_CLASSE     AS TIPOCC"+ CRLF 
cQuery +=      ", CTT_CCSUP      AS CCSUP"+ CRLF 

// tratamento de campos especificos
If CtbExDtFim("CT1") 
	cQuery += ", CT1_DTEXSF AS CT1DTEXSF" + CRLF 
EndIf
If CtbExDtFim("CTT") 
	cQuery += ", CTT_DTEXSF AS CTTDTEXSF"+ CRLF 
EndIf

//+-----------------------------------------------------------------------+
//| TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO                      |
//+-----------------------------------------------------------------------+
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO

If !Empty( cFilUsu )								//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				    //// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len( aStrSTRU )

	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += ", " + aStrSTRU[nStr][1]			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                

cQuery += cCampUSU	+ CRLF 

//+-----------------------------------------------------------------------+
//| FROM                                                                  |
//+-----------------------------------------------------------------------+
cQuery += " FROM  ("+ CRLF 

//+-----------------------------------------------------------------------+
//| WHERE PRINCIPAL                                                       |
//+-----------------------------------------------------------------------+
// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
// FILTRA SOMENTE AS CONTAS DO COM O SETOFBOOKS
If !Empty( aSetOfBook[1] )
	cWhere := AddSqlExpr( cWhere , "CT1.CT1_BOOK LIKE '%" + aSetOfBook[1] + "%' " ) + CRLF 
	cWhere := AddSqlExpr( cWhere , "CTT.CTT_BOOK LIKE '%" + aSetOfBook[1] + "%' " ) + CRLF 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFilCT3 := GetRngFil( aSelFil, "CT3", .T., @cTmpCT3Fil )
	aAdd(aTmpFil, cTmpCT3Fil)
	cQryFilCT7 := GetRngFil( aSelFil, "CT7", .T., @cTmpCT7Fil )
	aAdd(aTmpFil, cTmpCT7Fil)
Endif

//+-----------------------------------------------------------------------+
//| WHERE CT3                                                             |
//+-----------------------------------------------------------------------+
cWhrCT3 := " WHERE CT3.CT3_FILIAL " + cQryFilCT3
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_CONTA >= " 	, cContaIni )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_CONTA <= " 	, cContaFim )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_CUSTO >= " 	, cCustoIni )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_CUSTO <= " 	, cCustoFim )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_MOEDA =  "  	, cMoeda    )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.CT3_TPSALD = " 	, cTpSald   )+ CRLF 
cWhrCT3 := AddSqlExpr( cWhrCT3 , "CT3.D_E_L_E_T_ = ' '"           	)+ CRLF 

//+-----------------------------------------------------------------------+
//| WHERE CT7                                                             |
//+-----------------------------------------------------------------------+
cWhrCT7 := " WHERE CT7.CT7_FILIAL " + cQryFilCT7
cWhrCT7 := AddSqlExpr( cWhrCT7 , "CT7.CT7_CONTA >= "    , cContaIni	)+ CRLF 
cWhrCT7 := AddSqlExpr( cWhrCT7 , "CT7.CT7_CONTA <= "    , cContaFim	)+ CRLF 
cWhrCT7 := AddSqlExpr( cWhrCT7 , "CT7.CT7_MOEDA =  "    , cMoeda  	)+ CRLF 
cWhrCT7 := AddSqlExpr( cWhrCT7 , "CT7.CT7_TPSALD = "    , cTpSald 	)+ CRLF 
cWhrCT7 := AddSqlExpr( cWhrCT7 , "CT7.D_E_L_E_T_ = ' '"					)+ CRLF 

//+-----------------------------------------------------------------------+
//| SALDO ATUAL DEBITO E CREDITO                                          |
//+-----------------------------------------------------------------------+
cFrom1 := " SELECT CT3.CT3_CONTA  AS CONTA" + CRLF 
cFrom1 +=    ", CT3.CT3_CUSTO  AS CUSTO"  + CRLF 
cFrom1 +=    ", 0 AS SALDOANTDB" + CRLF 
cFrom1 +=    ", 0 AS SLDLPANTDB" + CRLF 
cFrom1 +=    ", 0 AS SALDOANTCR" + CRLF 
cFrom1 +=    ", 0 AS SLDLPANTCR" + CRLF 
cFrom1 +=    ", SUM( CT3.CT3_DEBITO ) AS SALDODEB" + CRLF 
cFrom1 +=    ", 0 AS MOVLPDEB" + CRLF 
cFrom1 +=    ", SUM( CT3.CT3_CREDIT ) AS SALDOCRD" + CRLF 
cFrom1 +=    ", 0 AS MOVLPCRD" + CRLF 
cFrom1 +=    " FROM " + RetSqlName( "CT3" ) + " CT3" + CRLF 

// adiciona a condição do filtro
cFrom1 += cWhrCt3 + CRLF 

// filtro especifico desta query
cFrom1 := AddSqlExpr( cFrom1 , "CT3_DATA >=" , dDataIni ) + CRLF 
cFrom1 := AddSqlExpr( cFrom1 , "CT3_DATA <=" , dDataFim ) + CRLF 

cFrom1 += " GROUP BY CT3.CT3_CUSTO, CT3.CT3_CONTA " + CRLF 

// adiciono a primeiro from na query principal
cQuery += cFrom1 + " UNION ALL " + CRLF 

cFrom2 := " SELECT CT7_CONTA  AS CONTA" + CRLF 
cFrom2 +=    ", ' ' AS CUSTO" + CRLF 
cFrom2 +=    ", 0 AS SALDOANTDB" + CRLF 
cFrom2 +=    ", 0 AS SLDLPANTDB" + CRLF 
cFrom2 +=    ", 0 AS SALDOANTCR" + CRLF 
cFrom2 +=    ", 0 AS SLDLPANTCR" + CRLF 
cFrom2 +=    ", CT7_DEBITO - "+StrTran(cIsNull,"CAMPO","CT3_DEBITO") +" AS SALDODEB " + CRLF 
cFrom2 +=    ", 0 AS MOVLPDEB" + CRLF 
cFrom2 +=    ", CT7_CREDIT - "+StrTran(cIsNull,"CAMPO","CT3_CREDIT") +" AS SALDOCRD " + CRLF 
cFrom2 +=    ", 0 AS MOVLPCRD" + CRLF 
cFrom2 +=    " FROM "  + CRLF 
cFrom2 +=    " (  " + CRLF 
cFrom2 +=    " SELECT " + CRLF 
cFrom2 +=    " 	CT7.CT7_CONTA , " + CRLF 
cFrom2 +=    " 		SUM( CT7.CT7_DEBITO ) AS CT7_DEBITO," + CRLF 
cFrom2 +=    " 		SUM( CT7.CT7_CREDIT ) AS CT7_CREDIT " + CRLF 
cFrom2 +=    " 	FROM "+ RetSqlName( "CT7" ) + " CT7 " + CRLF 
// adiciona a condição do filtro
cFrom2 += cWhrCt7 + CRLF 
// filtro especifico desta query
cFrom2 := AddSqlExpr( cFrom2 , "CT7_DATA >=" , dDataIni ) + CRLF 
cFrom2 := AddSqlExpr( cFrom2 , "CT7_DATA <=" , dDataFim ) + CRLF 
cFrom2 +=    " 	GROUP BY " + CRLF 
cFrom2 +=    " 		CT7.CT7_CONTA  " + CRLF 
cFrom2 +=    " 	)CT7_ORIGINAL  LEFT OUTER JOIN " + CRLF 
cFrom2 +=    " 	(" + CRLF 
cFrom2 +=    " 		SELECT " + CRLF 
cFrom2 +=    " 			CT3.CT3_CONTA  , " + CRLF 
cFrom2 +=    " 			SUM( CT3.CT3_DEBITO ) AS CT3_DEBITO,"  + CRLF 
cFrom2 +=    " 			SUM( CT3.CT3_CREDIT ) AS CT3_CREDIT " + CRLF 
cFrom2 +=    " 		FROM "+ RetSqlName( "CT3" ) + " CT3 " + CRLF 
// adiciona a condição do filtro CT3
cFrom2 += cWhrCt3 + CRLF 
// filtro especifico desta query
cFrom2 := AddSqlExpr( cFrom2 , "CT3_DATA >=" , dDataIni ) + CRLF 
cFrom2 := AddSqlExpr( cFrom2 , "CT3_DATA <=" , dDataFim ) + CRLF 
cFrom2 +=    " 		GROUP BY " + CRLF 
cFrom2 +=    " 				 CT3.CT3_CONTA  " + CRLF 
cFrom2 +=    " 	)CT3_ORIGINAL ON"  + CRLF 
cFrom2 +=    " 		CT7_ORIGINAL.CT7_CONTA = CT3_ORIGINAL.CT3_CONTA " + CRLF 


cQuery += cFrom2 + " UNION ALL " + CRLF 

//+-----------------------------------------------------------------------+
//| SALDO ANTERIOR DEBITO E CREDITO                                       |
//+-----------------------------------------------------------------------+
cFrom3 := "SELECT CT3.CT3_CONTA  AS CONTA"  + CRLF 
cFrom3 +=      ", CT3.CT3_CUSTO  AS CUSTO"  + CRLF 
cFrom3 +=      ", SUM( CT3.CT3_DEBITO ) AS SALDOANTDB" + CRLF 
cFrom3 +=      ", 0 AS SLDLPANTDB" + CRLF 
cFrom3 +=      ", SUM( CT3.CT3_CREDIT ) AS SALDOANTCR" + CRLF 
cFrom3 +=      ", 0 AS SLDLPANTCR" + CRLF 
cFrom3 +=      ", 0 AS SALDODEB" + CRLF 
cFrom3 +=      ", 0 AS MOVLPDEB" + CRLF 
cFrom3 +=      ", 0 AS SALDOCRD" + CRLF 
cFrom3 +=      ", 0 AS MOVLPCRD" + CRLF  
cFrom3 +=  " FROM " + RetSqlName( "CT3" ) + " CT3" + CRLF 

// adiciona a condição do filtro
cFrom3 += cWhrCt3 + CRLF 

// filtro especifico desta query
cFrom3 := AddSqlExpr( cFrom3 , "CT3_DATA <" , dDataIni ) + CRLF 

cFrom3 += " GROUP BY CT3.CT3_CUSTO  , CT3.CT3_CONTA " + CRLF 

cQuery += cFrom3 + " UNION ALL " + CRLF 

cFrom4 := "SELECT CT7_CONTA  AS CONTA " + CRLF 
cFrom4 +=    ", ' ' AS CUSTO " + CRLF 
cFrom4 +=    ", CT7_DEBITO - "+StrTran(cIsNull,"CAMPO","CT3_DEBITO") +" AS SALDOANTDB" + CRLF 
cFrom4 +=    ", 0 AS SLDLPANTDB" + CRLF 
cFrom4 +=    ", CT7_CREDIT - "+StrTran(cIsNull,"CAMPO","CT3_CREDIT") +" AS SALDOANTCR" + CRLF 
cFrom4 +=    ", 0 AS SLDLPANTCR" + CRLF 
cFrom4 +=    ", 0 AS SALDODEB" + CRLF 
cFrom4 +=    ", 0 AS MOVLPDEB" + CRLF 
cFrom4 +=    ", 0 AS SALDOCRD" + CRLF  
cFrom4 +=    ", 0 AS MOVLPCRD" + CRLF 
cFrom4 +=    " FROM "  + CRLF 
cFrom4 +=    " (  " + CRLF 
cFrom4 +=    " SELECT " + CRLF 
cFrom4 +=    " 	CT7.CT7_CONTA , " + CRLF 
cFrom4 +=    " 		SUM( CT7.CT7_DEBITO ) AS CT7_DEBITO," + CRLF 
cFrom4 +=    " 		SUM( CT7.CT7_CREDIT ) AS CT7_CREDIT " + CRLF 
cFrom4 +=    " 	FROM "+ RetSqlName( "CT7" ) + " CT7 " + CRLF 
cFrom4 += cWhrCt7 + CRLF 
// filtro especifico desta query
cFrom4 := AddSqlExpr( cFrom4 , "CT7_DATA <" , dDataIni ) + CRLF 
cFrom4 +=    " 	GROUP BY " + CRLF 
cFrom4 +=    " 		CT7.CT7_CONTA  " + CRLF 
cFrom4 +=    " 	)CT7_ANTERIOR  LEFT OUTER JOIN " + CRLF 
cFrom4 +=    " 	(" + CRLF 
cFrom4 +=    " 		SELECT " + CRLF 
cFrom4 +=    " 			CT3.CT3_CONTA  , " + CRLF 
cFrom4 +=    " 			SUM( CT3.CT3_DEBITO ) AS CT3_DEBITO,"  + CRLF 
cFrom4 +=    " 			SUM( CT3.CT3_CREDIT ) AS CT3_CREDIT " + CRLF 
cFrom4 +=    " 		FROM "+ RetSqlName( "CT3" ) + " CT3 " + CRLF 
// adiciona a condição do filtro CT3
cFrom4 += cWhrCt3 + CRLF 
// filtro especifico desta query
cFrom4 := AddSqlExpr( cFrom4 , "CT3_DATA <" , dDataIni ) + CRLF 
cFrom4 +=    " 		GROUP BY " + CRLF 
cFrom4 +=    " 				 CT3.CT3_CONTA  " + CRLF 
cFrom4 +=    " 	)CT3_ANTERIOR ON" + CRLF 
cFrom4 +=    " 		CT7_ANTERIOR.CT7_CONTA = CT3_ANTERIOR.CT3_CONTA" + CRLF 

cQuery += cFrom4

IF lImpAntLp
	cQuery += " UNION ALL " + CRLF 

	// confição de filtro padrão para o LP
	// filtragem no CT3
	cExp := AddSqlExpr( "CT3_DTLP <> ' '" 	, "CT3_DTLP >=" , dDataLP	)+ CRLF 
	cExp := "( " + cExp + " )"  // adiciono os parentes

	cExp1 := AddSqlExpr( "CT3_DTLP = ''" 	, "CT3_DATA >=" , dDataLP  	)+ CRLF 
	cExp1 := AddSqlExpr( cExp1 				, "CT3_DTLP >=" , dDataLP  	)+ CRLF 

	cExp1 := "( " + cExp1 + " )"
	 
	cWhrLp1 := " AND ( " + cExp + " OR "  + cExp1 + " )"
	
	// confição de filtro padrão para o LP
	// filtragem no CT7
	cExp := AddSqlExpr( "CT7_DTLP <> ' '" 	, "CT7_DTLP >=" , dDataLP	)+ CRLF 

	cExp := "( " + cExp + " )"  // adiciono os parentes

	cExp1 := AddSqlExpr( "CT7_DTLP = ''" 	, "CT7_DATA >=" , dDataLP  	)+ CRLF 
	cExp1 := AddSqlExpr( cExp1 				, "CT7_DTLP >=" , dDataLP  	)+ CRLF 
	cExp1 := "( " + cExp1 + " )"
	 
	cWhrLp2 := " AND ( " + cExp + " OR "  + cExp1 + " )"

	//+-----------------------------------------------------------------------+
	//| SALDO ATUAL DE LP DEBITO E CREDITO                                    |
	//+-----------------------------------------------------------------------+
	cFrom1 := "SELECT CT3.CT3_CONTA  AS CONTA"  + CRLF 
	cFrom1 +=	 ", CT3.CT3_CUSTO  AS CUSTO"  + CRLF 
	cFrom1 +=	 ", 0 AS SALDOANTDB" + CRLF 
	cFrom1 +=	 ", 0 AS SLDLPANTDB" + CRLF 
	cFrom1 +=	 ", 0 AS SALDOANTCR" + CRLF 
	cFrom1 +=	 ", 0 AS SLDLPANTCR" + CRLF 
	cFrom1 +=	 ", 0 AS SALDODEB" + CRLF 
	cFrom1 +=	 ", SUM( CT3.CT3_DEBITO ) AS MOVLPDEB" + CRLF 
	cFrom1 +=	 ", 0 AS SALDOCRD" + CRLF 
	cFrom1 +=	 ", SUM( CT3.CT3_CREDIT ) AS MOVLPCRD" + CRLF 
	cFrom1 +=	 " FROM " + RetSqlName( "CT3" ) + " CT3" + CRLF 
	
	// adiciona a condição do filtro
	cFrom1 += cWhrCt3 + CRLF 
	
	// filtro especifico desta query
	cFrom1 := AddSqlExpr( cFrom1 , "CT3_DATA >=" , dDataIni ) + CRLF 
	cFrom1 := AddSqlExpr( cFrom1 , "CT3_DATA <=" , dDataFim ) + CRLF 
	
	cFrom1 := AddSqlExpr( cFrom1 , "CT3_LP = " , "Z" ) + CRLF 
	cFrom1 += cWhrLp1 + CRLF 
		
	cFrom1 += " GROUP BY CT3.CT3_CUSTO, CT3.CT3_CONTA " + CRLF 
	
	// adiciono a primeiro from na query principal
	cQuery += cFrom1 + " UNION ALL " + CRLF 
 
	cFrom2 := "SELECT CT7_CONTA  AS CONTA" + CRLF 
	cFrom2 +=    ", ' ' AS CUSTO" + CRLF 
	cFrom2 +=    ", 0 AS SALDOANTDB" + CRLF 
	cFrom2 +=    ", 0 AS SLDLPANTDB" + CRLF 
	cFrom2 +=    ", 0 AS SALDOANTCR" + CRLF 
	cFrom2 +=    ", 0 AS SLDLPANTCR" + CRLF 
	cFrom2 +=    ", 0 AS SALDODEB" + CRLF 
	cFrom2 +=    ", CT7_DEBITO - "+StrTran(cIsNull,"CAMPO","CT3_DEBITO") +" AS MOVLPDEB" + CRLF 
	cFrom2 +=    ", 0 AS SALDOCRD" + CRLF 
	cFrom2 +=    ", CT7_CREDIT - "+StrTran(cIsNull,"CAMPO","CT3_CREDIT") +" AS MOVLPCRD" + CRLF 
	cFrom2 +=    " FROM "  + CRLF 
	cFrom2 +=    " (  " + CRLF 
	cFrom2 +=    " SELECT " + CRLF 
	cFrom2 +=    " 	CT7.CT7_CONTA , " + CRLF 
	cFrom2 +=    " 		SUM( CT7.CT7_DEBITO ) AS CT7_DEBITO," + CRLF 
	cFrom2 +=    " 		SUM( CT7.CT7_CREDIT ) AS CT7_CREDIT " + CRLF 
	cFrom2 +=    " 	FROM "+ RetSqlName( "CT7" ) + " CT7 " + CRLF 
	// adiciona a condição do filtro
	cFrom2 += cWhrCt7 + CRLF 
	// filtro especifico desta query 
	cFrom2 := AddSqlExpr( cFrom2 , "CT7_DATA >=" , dDataIni ) + CRLF 
	cFrom2 := AddSqlExpr( cFrom2 , "CT7_DATA <=" , dDataFim ) + CRLF 
	cFrom2 := AddSqlExpr( cFrom2 , "CT7_LP = " , "Z" ) + CRLF 
	cFrom2 += cWhrLp2	  + CRLF 
	cFrom2 +=    " 	GROUP BY " + CRLF 
	cFrom2 +=    " 		CT7.CT7_CONTA  " + CRLF 
	cFrom2 +=    " 	)CT7_LPORIGINAL  LEFT OUTER JOIN " + CRLF 
	cFrom2 +=    " 	(" + CRLF 
	cFrom2 +=    " 		SELECT " + CRLF 
	cFrom2 +=    " 			CT3.CT3_CONTA  , " + CRLF 
	cFrom2 +=    " 			SUM( CT3.CT3_DEBITO ) AS CT3_DEBITO,"  + CRLF 
	cFrom2 +=    " 			SUM( CT3.CT3_CREDIT ) AS CT3_CREDIT " + CRLF 
	cFrom2 +=    " 		FROM "+ RetSqlName( "CT3" ) + " CT3 " + CRLF 
	// adiciona a condição do filtro CT3
	cFrom2 += cWhrCt3 + CRLF 
	// filtro especifico desta query
	cFrom2 := AddSqlExpr( cFrom2 , "CT3_DATA >=" , dDataIni ) + CRLF 
	cFrom2 := AddSqlExpr( cFrom2 , "CT3_DATA <=" , dDataFim ) + CRLF 
	cFrom2 := AddSqlExpr( cFrom2 , "CT3_LP = " , "Z" ) + CRLF 
	cFrom2 += cWhrLp1 + CRLF 
	cFrom2 +=    " 		GROUP BY " + CRLF 
	cFrom2 +=    " 				 CT3.CT3_CONTA  " + CRLF 
	cFrom2 +=    " 	)CT3_LPORIGINAL ON" + CRLF 
	cFrom2 +=    " 		CT7_LPORIGINAL.CT7_CONTA = CT3_LPORIGINAL.CT3_CONTA" + CRLF 
		

	cQuery += cFrom2 + " UNION ALL " + CRLF 
	
	//+-----------------------------------------------------------------------+
	//| SALDO ANTERIOR DEBITO E CREDITO                                       |
	//+-----------------------------------------------------------------------+
	cFrom3 := "SELECT CT3.CT3_CONTA  AS CONTA"  + CRLF 
	cFrom3 +=		", CT3.CT3_CUSTO  AS CUSTO"  + CRLF 
	cFrom3 +=		", 0 AS SALDOANTDB" + CRLF 
	cFrom3 +=		", SUM( CT3.CT3_DEBITO ) AS SLDLPANTDB" + CRLF 
	cFrom3 +=		", 0 AS SALDOANTCR" + CRLF 
	cFrom3 +=		", SUM( CT3.CT3_CREDIT ) AS SLDLPANTCR" + CRLF 
	cFrom3 +=		", 0 AS SALDODEB" + CRLF 
	cFrom3 +=		", 0 AS MOVLPDEB" + CRLF 
	cFrom3 +=		", 0 AS SALDOCRD" + CRLF 
	cFrom3 +=		", 0 AS MOVLPCRD" + CRLF 
	cFrom3 +=		" FROM " + RetSqlName( "CT3" ) + " CT3" + CRLF 
	
	// adiciona a condição do filtro
	cFrom3 += cWhrCt3 + CRLF 
	
	// filtro especifico desta query
	cFrom3 := AddSqlExpr( cFrom3 , "CT3_DATA <" , dDataIni ) + CRLF 
	cFrom3 += cWhrLp1 + CRLF 
	
	cFrom3 += " GROUP BY CT3.CT3_CUSTO  , CT3.CT3_CONTA " + CRLF 
	
	cQuery += cFrom3 + " UNION ALL " + CRLF 

	cFrom4 := "SELECT CT7_CONTA  AS CONTA " + CRLF 
	cFrom4 +=    ", ' ' AS CUSTO " + CRLF 
	cFrom4 +=    ", 0 AS SALDOANTDB" + CRLF 
	cFrom4 +=    ", CT7_DEBITO - "+StrTran(cIsNull,"CAMPO","CT3_DEBITO") +"  AS SLDLPANTDB" + CRLF 
	cFrom4 +=    ", 0 AS SALDOANTCR" + CRLF 
	cFrom4 +=    ", CT7_CREDIT - "+StrTran(cIsNull,"CAMPO","CT3_CREDIT") +"  AS SLDLPANTCR" + CRLF 
	cFrom4 +=    ", 0 AS SALDODEB" + CRLF 
	cFrom4 +=    ", 0 AS MOVLPDEB" + CRLF 
	cFrom4 +=    ", 0 AS SALDOCRD" + CRLF 
	cFrom4 +=    ", 0 AS MOVLPCRD" + CRLF 
	cFrom4 +=    " FROM "  + CRLF 
	cFrom4 +=    " (  " + CRLF 
	cFrom4 +=    " SELECT " + CRLF 
	cFrom4 +=    " 	CT7.CT7_CONTA , " + CRLF 
	cFrom4 +=    " 		SUM( CT7.CT7_DEBITO ) AS CT7_DEBITO," + CRLF 
	cFrom4 +=    " 		SUM( CT7.CT7_CREDIT ) AS CT7_CREDIT " + CRLF 
	cFrom4 +=    " 	FROM "+ RetSqlName( "CT7" ) + " CT7 " + CRLF 
	cFrom4 += cWhrCt7 + CRLF 
	// filtro especifico desta query
	cFrom4 := AddSqlExpr( cFrom4 , "CT7_DATA <" , dDataIni ) + CRLF 
	cFrom4 += cWhrLp2 + CRLF 
	cFrom4 +=    " 	GROUP BY " + CRLF 
	cFrom4 +=    " 		CT7.CT7_CONTA  " + CRLF 
	cFrom4 +=    " 	)CT7_LPANTERIOR  LEFT OUTER JOIN " + CRLF 
	cFrom4 +=    " 	(" + CRLF 
	cFrom4 +=    " 		SELECT " + CRLF 
	cFrom4 +=    " 			CT3.CT3_CONTA  , " + CRLF 
	cFrom4 +=    " 			SUM( CT3.CT3_DEBITO ) AS CT3_DEBITO,"  + CRLF 
	cFrom4 +=    " 			SUM( CT3.CT3_CREDIT ) AS CT3_CREDIT " + CRLF 
	cFrom4 +=    " 		FROM "+ RetSqlName( "CT3" ) + " CT3 " + CRLF 
	// adiciona a condição do filtro CT3
	cFrom4 += cWhrCt3 + CRLF 
	// filtro especifico desta query
	cFrom4 := AddSqlExpr( cFrom4 , "CT3_DATA <" , dDataIni ) + CRLF 
	cFrom4 += cWhrLp1   + CRLF 
	cFrom4 +=    " 		GROUP BY " + CRLF 
	cFrom4 +=    " 				 CT3.CT3_CONTA  " + CRLF 
	cFrom4 +=    " 	)CT3_LPANTERIOR ON" + CRLF 
	cFrom4 +=    " 		CT7_LPANTERIOR.CT7_CONTA = CT3_LPANTERIOR.CT3_CONTA" + CRLF 
		 
	cQuery += cFrom4 + CRLF 

Endif

cQuery += " ) QRY1 " + CRLF 

cQuery += "  LEFT OUTER JOIN " + RetSqlName("CT1") + " CT1 ON " 
cQuery += " 	CT1.CT1_CONTA = QRY1.CONTA AND
cQuery += " 	CT1_FILIAL ='" + xFilial("CT1") + "' AND "
cQuery += " 	CT1.D_E_L_E_T_ = ' ' " 

cQuery += "  LEFT OUTER JOIN " + RetSqlName("CTT") + " CTT ON " 
cQuery += " 	CTT.CTT_CUSTO = QRY1.CUSTO AND "
cQuery += " 	CTT_FILIAL = '" + xFilial("CTT") + "' AND "
cQuery += " 	CTT.D_E_L_E_T_ = ' ' " 

// adiciono as condições de filtragem
cQuery += cWhere + CRLF 

cQuery += " GROUP BY CONTA, CUSTO, CT1.CT1_DESC01, CT1.CT1_NORMAL, CT1_RES, CT1_DESC01, CT1_CTASUP, CTT_RES, CT1_GRUPO, CTT_DESC01, CT1_CLASSE, CTT_CLASSE, CTT_CCSUP " + CRLF 

// tratamento de campos especificos
If CtbExDtFim("CT1") 
	cQuery += ", CT1_DTEXSF"  + CRLF 
EndIf
If CtbExDtFim("CTT") 
	cQuery += ", CTT_DTEXSF" + CRLF 
EndIf

cQuery += cCampUSU + CRLF 

cQuery += " ORDER BY CONTA, CUSTO" + CRLF 

cQuery := ChangeQuery(cQuery )

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , "TRBTMP" , .T. , .F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB"  ,"N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD"  ,"N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","MOVLPDEB"  ,"N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","MOVLPCRD"  ,"N",aTamVlr[1],aTamVlr[2])	    

If CtbExDtFim("CT1") 
	TCSetField("TRBTMP","CT1DTEXSF","D",8,0)	
EndIf

If CtbExDtFim("CTT") 
	TCSetField("TRBTMP","CTTDTEXSF","D",8,0)	
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT4BlnQry ºAutor  ³Simone Mie Sato     º Data ³  26/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Item Cotnabil                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT4BlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cItemIni,cItemFim,cMoeda,;
					cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT4_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local cQryFil	:= ""
Local cTmpCT4Fil
Local aAreaCT4 := {}
Local lCtrb100 := IsInCallStack( "CTBR100" )

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}
DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP 	:= CTOD("  /  /  ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CT4_FILIAL " + GetRngFil( aSelFil, "CT4", .T., @cTmpCT4Fil )
	aAdd(aTmpFil, cTmpCT4Fil)
Endif

If lCtrb100
	aAreaCT4 := CT4->( GetArea() ) 
	CT4->( MsSeek( xFilial( "CT4" ) ) )
EndIf

cQuery := " SELECT CTD_ITEM ITEM,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_GRUPO GRUPO,  "
cQuery += " 	CT1_CTASUP SUPERIOR, CTD_RES ITRES, CTD_ITSUP ITSUP, CT1_CLASSE TIPOCONTA, CTD_CLASSE TIPOITEM,  	"
If CtbExDtFim("CT1") 
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTD") 
	cQuery += " CTD_DTEXSF CTDDTEXSF, "
EndIf

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO

If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTD_DESC01 DESCITEM, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTD_DESC"+cMoeda+" DESCITEM, CT1_DESC01 DESCCTA01, CTD_DESC01 DESCIT01, "                                                   	
EndIf
cQuery += " 	(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM  "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTDB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE "  + Iif( lCtrb100 , "ARQ2.CTD_FILIAL " + GetRngFil( aSelFil, "CTD", .T., @cTmpCT4Fil ),cQryFil) //Alteracao Bruno Matos
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM  "
	Else
		cQuery += " 			WHERE ARQ2.CTD_ITEM	= CT4_ITEM  "
	Endif
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf

cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + Iif( lCtrb100 ,"  ARQ2.CTD_FILIAL " + GetRngFil( aSelFil, "CTD", .T., @cTmpCT4Fil ),cQryFil) //Alteracao Bruno Matos
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM  "
	Else
		cQuery += " 			WHERE ARQ2.CTD_ITEM	= CT4_ITEM  "
	Endif
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf

cQuery += " 		(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "

If lCtrb100
	cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"	
EndIF

cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "	
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"					
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
EndIf

cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
If lCtrb100
	cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"		
EndIF
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "	
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"			
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTD")+" ARQ2 "
cQuery += " 	WHERE  ARQ.CT1_FILIAL " + Iif( lCtrb100 ,GetRngFil( aSelFil, "CT1", .T., @cTmpCT4Fil ),"= '" + xFilial("CT1") + "'") //Alteracao Bruno Matos
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ2.CTD_FILIAL " + Iif( lCtrb100 ,GetRngFil( aSelFil, "CTD", .T., @cTmpCT4Fil ),"= '" + xFilial("CTD") + "'") //Alteracao Bruno Matos
cQuery += " 	AND ARQ2.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 	AND ARQ2.CTD_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "
    
If !lVlrZerado .and. !lImpAntLp
	cQuery += " 	AND ((SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"			
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"			
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"			
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	If lCtrb100
		cQuery += " 			AND ARQ2.CTD_FILIAL	='"+xFilial("CTD",CT4->CT4_FILIAL)+"'"			
	EndIF
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 )"		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	
If CtbExDtFim("CT1") 
	TcSetField("TRBTMP","CT1DTEXSF","D",8,0)	
EndIf

If CtbExDtFim("CTD") 
	TcSetField("TRBTMP","CTDDTEXSF","D",8,0)	
EndIf

If lImpAntLP
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
EndIf

If lCtrb100 
	RestArea( aAreaCT4 )
EndIf

aSize( aAreaCT4 , 0 )
aAreaCT4 := Nil
RestArea(aAreaQry)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtCtEntSup ³Autor  ³ Simone Mie Sato       ³ Data ³ 06.11.02 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas de entidade/conta                 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtCtEntSup(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias	= Alias a ser utilizado             	               		 ³±±
±±³          ³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtCtEntSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda)
		
Local aSaveArea	:= GetArea()				
Local cCadAlias	:= ""
Local cCodSup	:= ""     
Local cCodEnt	:= ""
Local cConta	:= ""
Local cDescCta	:= ""
Local cEntSup	:= ""
Local cDescEnt	:= ""
Local cSeek		:= ""
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0
Local nMovimento:= 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nsaldoAtuC:= 0
Local nRegTmp	:= 0
Local nMeter	:= 0
Local aRegInc   := {}

Do Case
Case cAlias == "CT3" 
	cCadAlias 	:= 'CTT'
	cCodSup		:= "CCSUP" 	
	cCodEnt		:= "CUSTO"
Case cAlias == "CT4"
	cCadAlias 	:= 'CTD'
	cCodSup		:=	"ITSUP"
	cCodEnt		:= "ITEM"
Case cAlias == "CTI"
	cCadAlias 	:= 'CTH'
	cCodSup		:=	"CLSUP"
	cCodEnt		:= "CLVL"
EndCase
				         
// Grava sinteticas
dbSelectArea("cArqTmp")	
dbGoTop()  
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
While!Eof()                                 
                                            
	nSaldoAnt	:= SALDOANT
	nSaldoAtu	:= SALDOATU
	nSaldoDeb	:= SALDODEB
	nSaldoCrd	:= SALDOCRD   
	nMovimento	:= MOVIMENTO
	nSaldoAntD	:= SALDOANTDB
	nSaldoAntC	:= SALDOANTCR	
	nSaldoAtuD	:= SALDOATUDB
	nsaldoAtuC	:= SALDOATUCR

	nRegTmp := Recno()  
	
	If aScan(aRegInc, nRegTmp) > 0  //se encontrar recno que foi incluido por esta funcao despreza-o
		dbSkip()                    //pois ja subiu ate o topo na atualizacao das superiores
		Loop
	EndIf		
	
	dbSelectArea(cCadAlias)
	dbSetOrder(1)        
	MsSeek(xFilial(cCadAlias)+&("cArqTmp->"+cCodEnt))
	
	If Empty(&(cCadAlias+"->"+cCadAlias+"_"+cCodSup))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias)
	EndIf		
	MsSeek(xFilial(cCadAlias)+ &("cArqTmp->"+cCodSup))
		
	While !Eof() .And. &(cCadAlias+"->"+cCadAlias+"_FILIAL") == xFilial(cCadAlias)

		cConta 	 := cArqTmp->CONTA		
		cDescCta := cArqTmp->DESCCTA
		
		cEntSup 	:= &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)
		cDescEnt	:= &(cCadAlias+"->"+cCadAlias+"_DESC"+cMoeda)

		If Empty(cDescEnt)	// Caso nao preencher descricao da moeda selecionada
			cDescEnt	:=&(cCadAlias+"->"+cCadAlias+"_DESC01")
		Endif		

		cSeek 		:= cConta+cEntSup
		
		dbSelectArea("CT1")
		dbSetOrder(1)
		MsSeek(xFilial("CT1")+cConta,.F.)
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			dbAppend()
			aAdd(aRegInc, Recno())
			Do Case
			Case cAlias == 'CT3'      
				Replace CUSTO   	With cEntSup
				Replace DESCCC		With cDescEnt
				Replace TIPOCC 		With CTT->CTT_CLASSE			
				Replace CCSUP 		With CTT->CTT_CCSUP	
				Replace CCRES		With CTT->CTT_RES	
			Case cAlias == 'CT4'
				Replace ITEM		With cEntSup
				Replace DESCITEM	With cDescEnt
				Replace TIPOITEM 	With CTD->CTD_CLASSE
				Replace ITSUP  		With CTD->CTD_ITSUP		
				Replace ITEMRES		With CTD->CTD_RES									
			Case cAlias == 'CTI'                   
				Replace CLVL    	With cEntSup
				Replace DESCCLVL	With cDescEnt
				Replace TIPOCLVL 	With CTH->CTH_CLASSE
				Replace CLSUP    	With CTH->CTH_CLSUP
				Replace CLVLRES		With CTH->CTH_RES			
			EndCase			
			Replace CONTA		With cConta
			Replace DESCCTA 	With cDescCta
			Replace TIPOCONTA	With CT1->CT1_CLASSE
			Replace SUPERIOR	With CT1->CT1_CTASUP	
			Replace CTARES 		With CT1->CT1_RES						
		EndIf    
		
		Replace	 SALDOANT 	With SALDOANT + nSaldoAnt
		Replace  SALDOANTDB With SALDOANTDB + nSaldoAntD
		Replace  SALDOANTCR	With SALDOANTCR + nSaldoAntC		
		Replace  SALDOATU 	With SALDOATU + nSaldoAtu
		Replace  SALDOATUDB	With SALDOATUDB	+ nSaldoAtuD
		Replace  SALDOATUCR	With SALDOATUCR + nsaldoAtuC		
		Replace  SALDODEB 	With SALDODEB + nSaldoDeb
		Replace  SALDOCRD 	With SALDOCRD + nSaldoCrd
		If !lNImpMov
			Replace MOVIMENTO With MOVIMENTO + nMovimento
		Endif
   		
		dbSelectArea(cCadAlias)
		If Empty(&(cCadAlias+"->"+cCadAlias+"_"+cCodSup))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias)
			Exit                     						
		EndIf		

		dbSelectArea(cCadAlias)
		MsSeek(xFilial(cCadAlias)+ &("cArqTmp->"+cCodSup))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)					
	  	EndIf
  	EndIf
EndDo

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtEntConta³ Autor ³ Simone Mie Sato       ³ Data ³ 24.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Conta / Entidade   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             ³±±
±±³          ³ oText 	  = Controle da regua                             ³±±
±±³          ³ oDlg  	  = Janela                                        ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 ³±±
±±³          ³ dDataFinal = Data Final de processamento                   ³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       ³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         ³±±
±±³          ³ cMoeda     = Moeda		                                  ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   ³±±
±±³          ³ cAlias     = Alias para regua       	                      ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                    ³±±
±±³          ³ lItem      = Considera Item Contabil?                      ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                    ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico ³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?          ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                   ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtEntConta(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
						cContaFim,cEntidIni,cEntidFim,cMoeda,cSaldos,aSetOfBook,;
						cAlias,lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,lImpAntLP,dDataLP,;
						nDivide,lVlrZerado,lNImpMov)	           

Local aSaveArea := GetArea()

Local cConta	:= "" 
Local cCtaRes	:= ""  
Local cCodSup	:= ""
Local cTipoCta	:= ""
Local cDescCta	:= ""
Local cEntid	:= ""
Local cDescEnt	:= ""
Local cEntSup	:= ""
Local cCodRes	:= ""
Local cTipoEnt	:= ""
Local cCodEnt	:= ""   
Local cCCIni	:= ""
Local cCCFim	:= ""
Local cItemIni	:= ""
Local cItemFim	:= ""
Local cCadAlias	:= ""   

Local nSaldoDeb := 0
Local nSaldoCrd := 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nSaldoAtuC:= 0
Local nSldAnt	:= 0
Local nSldAtu	:= 0
Local nMovimento:= 0 
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM")) 
Local nTotal	:= 0
Local nMeter	:= 0
Local nCont		:= 0 

lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)


//Chama rotina para refazer os saldos basicos.Foi criado outra rotina porque 
//nao tenho data inicial nem data final para passar como parametro.
If !lAtSldBase
	Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cSaldos,,lAtSldBase)
EndIf	

If cAlias == 'CT3'
	cCadAlias	:= "CTT"                             
	cCodEnt		:= "CUSTO"                                                        
	cCodSup		:= "CCSUP"	
Elseif cAlias == 'CT4'                                                                
	cCadAlias	:= "CTD"                             
	cCodEnt		:= "ITEM" 
	cCodSup		:= "ITSUP"	
	cCCIni		:= ""
	cCCFim		:= Replicate("Z",nTamCC)   
ElseIf cAlias == 'CTI'
	cCadAlias	:= "CTH"                             
	cCodEnt		:= "CLVL"   
	cCodSup		:= "CLSUP"	               
	cCCIni		:= ""
	cCCFim		:= Replicate("Z",nTamCC)   
	cItemIni	:= ""
	cItemFim	:= Replicate("Z",nTamItem) 	
Endif

dbSelectArea("CT1")
dbSetOrder(3)

// Posiciona no primeiro item analitico 
MsSeek(xFilial()+"2"+cContaIni,.T.)
If ValType(oMeter) == "O"
	oMeter:SetTotal((cAlias)->(RecCount()))
	oMeter:Set(0)
EndIf
While !Eof() .And. CT1->CT1_FILIAL == xFilial("CT1").And. CT1->CT1_CONTA >= cContaIni .And. CT1->CT1_CONTA <= cContaFim .And. ;
		CT1->CT1_CLASSE <> '1'
		                                                            
	// Grava entidade analitica
	cConta		:= CT1->CT1_CONTA		
	cCtaRes  	:= CT1->CT1_RES
	cTipoCta	:= CT1->CT1_CLASSE
	cDescCta	:= &("CT1->CT1_DESC"+cMoeda)
	If Empty(cDescCta)		// Caso nao preencher descricao da moeda selecionada
		cDescCta := CT1->CT1_DESC01
	Endif
        
	// Caso tenha escolhido algum Set Of Book, verificar se a conta pertence a esse set of book.
	If !Empty(aSetOfBook[1])
		If !(aSetOfBook[1] $ CT1->CT1_BOOK)
			dbSkip()
			Loop
		EndIf
	EndIf		           

	dbSelectArea(cCadAlias)
	dbSetOrder(1)
	MsSeek(xFilial() + cEntidIni,.T.)

	While !Eof() .And. &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt) <= cEntidFim

		If &(cCadAlias+"->"+cCadAlias+"_CLASSE") = "1"		// Entidades sinteticas nao armazenam saldos
			DbSkip()
			Loop
		Endif
		
		// Caso tenha escolhido algum Set Of Book, verifico se a conta pertence a esse set.				
		If !Empty(aSetOfBook[1])
			If !(aSetOfBook[1] $ &(cCadAlias+"->"+cCadAlias+"_BOOK"))
				dbSkip()
				Loop
			EndIf
		EndIf		           	
	
		cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC"+cMoeda)	                      
		If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
			cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC01")
		Endif                                            

		cEntid 	 	:= &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)		
		cEntSup		:= &(cCadAlias+"->"+cCadAlias+"_"+cCodSup)		
		cTipoEnt	:= &(cCadAlias+"->"+cCadAlias+"_CLASSE")
		cCodRes		:= &(cCadAlias+"->"+cCadAlias+"_RES")

		//Calculo dos saldos
		If cAlias == 'CT3'
			aSaldoAnt := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataIni,cMoeda,cSaldos,,;
									lImpAntLP,dDataLP)
			aSaldoAtu := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataFim,cMoeda,cSaldos,,;
									lImpAntLP,dDataLP)
		ElseIf cAlias == 'CT4'	   
			aSaldoAnt	 := SaldTotCT4(cEntid,cEntid,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
			aSaldoAtu	 := SaldtotCT4(cEntid,cEntid,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
		ElseIf cAlias == 'CTI'		
			aSaldoAnt := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
			aSaldoAtu := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
		Endif
		
		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
		nSldAnt		:= nSaldoAntC - nSaldoAntD
	
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5]          
		nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
		nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
		nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
		  If nDivide > 1
			nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
			nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
		EndIf
			
		nMovimento	:= nSaldoCrd-nSaldoDeb

		If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			dbSkip()
			Loop
		EndIf	
		
		If lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0 ) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			If CtbExDtFim("CT1") 			
				//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
				//relatorio for maior, nao ira imprimir a entidade. 
  				If !CtbVlDtFim("CT1",dDataIni) 				                                 					
					dbSelectArea("CT1")
					dbSkip()
					Loop																
				EndIf                                                       
			EndIf
			
			If CtbExDtFim(cCadAlias) 			
				//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
				//relatorio for maior, nao ira imprimir a entidade. 
  				If !CtbVlDtFim(cCadAlias,dDataIni) 				                                 					
					dbSelectArea(cCadAlias)
					dbSkip()
					Loop																
				EndIf                                                       
			EndIf			
		EndIf   		
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)			
		If !MsSeek(CT1->CT1_CONTA+cEntid)
			dbAppend()
			Replace CONTA 		With CT1->CT1_CONTA
			Replace DESCCTA		With cDescCta
 			Replace NORMAL    	With CT1->CT1_NORMAL
 			Replace TIPOCONTA 	With CT1->CT1_CLASSE
			Replace GRUPO		With CT1->CT1_GRUPO
			Replace CTARES      With CT1->CT1_RES
			Replace SUPERIOR    With CT1->CT1_CTASUP
			If cAlias == 'CT3'
				Replace CUSTO	With cEntid			
				Replace CCRES	With cCodRes
				Replace TIPOCC  With cTipoEnt
				Replace DESCCC	With cDescEnt
				Replace CCSUP	With cEntSup
			ElseIf cAlias == 'CT4'
				Replace ITEM 	 With cEntid
				Replace ITEMRES  With cCodRes 
				Replace TIPOITEM With cTipoEnt
				Replace DESCITEM With cDescEnt
				Replace ITSUP	 With cEntSup
			ElseIf cAlias == 'CTI'
				Replace CLVL 	 With cEntid			
				Replace CLVLRES  With cCodRes
				Replace TIPOCLVL With cTipoEnt
				Replace DESCCLVL With cDescEnt
				Replace CLSUP	 With cEntSup
			Endif   
		Endif               
		
		If nDivide > 1
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont	
		EndIf	
				
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace SALDOANT With aSaldoAnt[6]
		Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
		
		Replace  SALDODEB With nSaldoDeb				// Saldo Debito
		Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
		If !lNImpMov
			Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
		Endif
		dbSelectArea(cCadAlias)
		dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"		
	    		oMeter:Set(nMeter)						
	   		EndIf
   		EndIf
	Enddo
	dbSelectArea("CT1")
    dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"    
	   		oMeter:Set(nMeter)						    
	  	EndIf
  	EndIf
EndDo	

RestArea(aSaveArea)

Return				

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT7BlnQry ºAutor  ³Simone Mie Sato     º Data ³  26/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Item Cotnabil                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT7BlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cMoeda,cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,cMoedaDsc,aSelFil,dDtCorte,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT4_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local lCT1EXDTFIM	:= CtbExDtFim("CT1") 
Local cQryFil	:= ""
Local cTmpCT7Fil

DEFAULT lImpAntLP := .F.
DEFAULT dDataLP	  := CTOD("  /  /  ")
DEFAULT cMoedaDsc := '01'
DEFAULT aSelFil	:= {}
DEFAULT dDtCorte  := CTOD("  /  /  ")
DEFAULT lTodasFil := .F.
DEFAULT aTmpFil	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CT7_FILIAL " + GetRngFil( aSelFil, "CT7", .T., @cTmpCT7Fil )
	aAdd(aTmpFil, cTmpCT7Fil)
Endif

cQuery := " SELECT CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
cQuery += " 	CT1_CTASUP SUPERIOR, CT1_CLASSE TIPOCONTA, CT1_GRUPO GRUPO,"

If CT1->( FieldPos( "CT1_NATCTA" ) ) > 0
	cQuery += " CT1_NATCTA NATCTA, "
Endif

If lCT1EXDTFIM
	cQuery += "     CT1_DTEXSF CT1DTEXSF, "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If ! Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				    //// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						

	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif

cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY

If CtbUso("CT1_DESC"+cMoedaDsc)  .And. !Empty(cMoedaDsc)   
	If cMoedaDsc = '01'
		cQuery += "		CT1_DESC01 DESCCTA, "                                                   	
	Else
		cQuery += "		CT1_DESC"+cMoedaDsc+" DESCCTA, CT1_DESC01 DESCCTA01, "                                                   	
   EndIf
Else
	If cMoeda == '01'
		cQuery += "		CT1_DESC01 DESCCTA, "                                                   	
	Else
		cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CT1_DESC01 DESCCTA01,  "                                                   	
	EndIf	
EndIf                                                       

cQuery += " 		(SELECT SUM(CT7_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
Else
	cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
Endif
cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'
	cQuery += " 			AND CT7_DATA >=  '"+DTOS(dDtCorte)+"' "
Endif
cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTDB, "  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'
	cQuery += " 		(SELECT SUM(CT7_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' "
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDANTCTDB, "  
EndIf

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT7_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³data de corte para calculo do saldo anterior - Usado em Portugal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 			AND CT7_DATA >=  '"+DTOS(dDtCorte)+"' "
	Endif

	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"	
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  

	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 		(SELECT SUM(CT7_DEBITO) "
		cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
		If !lTodasFil
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
		Else
			cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
		Endif
		cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
		cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' " 
		cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"
		cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
		cQuery += "  SLLPATCTDB, " 
	Endif
	
EndIf

cQuery += " 	  	(SELECT SUM(CT7_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
Else
	cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
Endif
cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
	cQuery += " 			AND CT7_DATA >=  '"+DTOS(dDtCorte)+"' "
Endif

cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTCR, "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
	cQuery += " 		(SELECT SUM(CT7_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' "
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDANTCTCR, "  
Endif
          
If lImpAntLP
	cQuery += " 	(SELECT SUM(CT7_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³data de corte para calculo do saldo anterior - Usado em Portugal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 			AND CT7_DATA >=  '"+DTOS(dDtCorte)+"' "
	Endif                      

	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "          

	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 		(SELECT SUM(CT7_CREDIT) "
		cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
		If !lTodasFil
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
		Else
			cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
		Endif
		cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
		cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' " 
		cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"
		cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
		cQuery += "  SLLPATCTCR, " 
	Endif

EndIf
cQuery += " 		(SELECT SUM(CT7_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
Else
	cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
Endif
cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
cQuery += "  SALDODEB, " 

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT7_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 
EndIf

cQuery += " 		(SELECT SUM(CT7_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
Else
	cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
Endif
cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
cQuery += "  SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CT7_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif
cQuery += " 	AND ARQ.D_E_L_E_T_ = ' ' "

    
If !lVlrZerado .And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += " 	AND	((SELECT ROUND(SUM(CT7_DEBITO),2)- ROUND(SUM(CT7_CREDIT),2) "		
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 			(SELECT SUM(CT7_DEBITO)  "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "	
	cQuery += " 			(SELECT SUM(CT7_CREDIT)  "
	cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	Else
		cQuery += " 			WHERE ARQ.CT1_CONTA	= CT7_CONTA "
	Endif
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '')<> 0) "	
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

If lCT1EXDTFIM
	TCSetField("TRBTMP","CT1DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXIS","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLIN","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLFI","D",8,0)
EndIf 

If lImpAntLP
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte )
	TcSetField("TRBTMP","SLDANTCTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDANTCTCR","N",aTamVlr[1],aTamVlr[2])	

	If lImpAntLP
		TcSetField("TRBTMP","SLLPATCTDB","N",aTamVlr[1],aTamVlr[2])	
		TcSetField("TRBTMP","SLLPATCTCR","N",aTamVlr[1],aTamVlr[2])	
	Endif
Endif
RestArea(aAreaQry)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtContaSup ³Autor  ³ Simone Mie Sato       ³ Data ³ 22.08.03 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas de conta =>relatorios             			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtContaSup()															 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtContaSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cMoedaDsc)							
		
Local aSaveArea	:= GetArea()				
Local cContaSup	:= ""
Local cDesc		:= ""
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0
Local nMovimento:= 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nsaldoAtuC:= 0
Local nReg   	:= 0
Local nRegTmp	:= 0
Local nMeter	:= 0
Local lSemestre 	:= FieldPos("SALDOSEM") > 0		// Saldo por semestre
Local lPeriodo0		:= FieldPos("SALDOPER") > 0		// Saldo dois periodos anteriores
Local cNatCta	:= "" 

DEFAULT cMoedaDsc	:= '01'

nSaldoAnt	:= SALDOANT
nSaldoAtu	:= SALDOATU
nSaldoDeb	:= SALDODEB
nSaldoCrd	:= SALDOCRD
nMovimento	:= MOVIMENTO			
		
nSaldoAtuD	:= SALDOATUDB
nSaldoAtuC	:= SALDOATUCR


// Grava sinteticas
dbSelectArea("cArqTmp")	
dbGoTop()  
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf

While !Eof()

	If cArqTmp->TIPOCONTA == "1"
		dbSkip()
		Loop
	EndIf
	
	nRegTmp	:= Recno()
	nSaldoAnt	:= SALDOANT
	nSaldoAtu	:= SALDOATU
	nSaldoDeb	:= SALDODEB
	nSaldoCrd	:= SALDOCRD
	nMovimento	:= MOVIMENTO					
	nSaldoAtuD	:= SALDOATUDB
	nSaldoAtuC	:= SALDOATUCR

	dbSelectArea("CT1")
	dbSetOrder(1)
		
	cContaSup := cArqTmp->SUPERIOR
	If Empty(cContaSup)
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea("CT1")
	EndIf		
	MsSeek(xFilial()+cContaSup)
		
	While !Eof() .And. CT1->CT1_FILIAL == xFilial()

		If Empty(cMoedaDsc)
			cDesc := &("CT1->CT1_DESC"+cMoeda)
		Else
			cDesc := &("CT1->CT1_DESC"+cMoedaDsc)
		EndIf
		
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := CT1->CT1_DESC01
		Endif

   		dbSelectArea("cArqTmp")
		dbSetOrder(1)

		If cArqTmp->( FieldPos( "NATCTA" ) ) > 0
			cNatCta := cArqTmp->NATCTA
		EndIf
			
		If !MsSeek(cContaSup)
			dbAppend()
			Replace CONTA		With cContaSup
			Replace SUPERIOR	With CT1->CT1_CTASUP
			Replace DESCCTA		With cDesc
			Replace TIPOCONTA	With CT1->CT1_CLASSE
			Replace CTARES    	With CT1->CT1_RES
			Replace NORMAL   	With CT1->CT1_NORMAL
			Replace GRUPO		With CT1->CT1_GRUPO
			If cArqTmp->( FieldPos( "NATCTA" ) ) > 0			
				Replace NATCTA		With cNatCta
			EndIf
		EndIf    

		Replace	SALDOANT 	With SALDOANT 	+ nSaldoAnt
		Replace SALDOANTDB  With SALDOANTDB + nSaldoAntD
		Replace SALDOANTCR	With SALDOANTCR + nSaldoAntC
		Replace SALDOATU 	With SALDOATU 	+ nSaldoAtu
		Replace SALDOATUDB	With SALDOATUDB	+ nSaldoAtuD
		Replace SALDOATUCR	With SALDOATUCR + nsaldoAtuC
		Replace SALDODEB 	With SALDODEB 	+ nSaldoDeb
		Replace SALDOCRD 	With SALDOCRD 	+ nSaldoCrd

		If !lNImpMov
			Replace MOVIMENTO With MOVIMENTO + nMovimento
		Endif

		If lSemestre		// Saldo por semestre
			Replace SALDOSEM With SALDOSEM 	+ nSaldoSEM
		Endif

   		If lPeriodo0		// Saldo dois periodos anteriores
			Replace SALDOPER With SALDOPER 	+ nSaldoSEM
		Endif
		
		dbSelectArea("CT1")
		cContaSup := CT1->CT1_CTASUP
		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
			Exit
		EndIf		
		MsSeek(xFilial()+cContaSup)
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"	
	   		oMeter:Set(nMeter)						
	  	EndIF
  	EndIf
EndDo
	
    	
RestArea(aSaveArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTUBlnQry ºAutor  ³Simone Mie Sato     º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query do CTU => Balancetes								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTUBlnQry(dDataIni,dDataFim,cAlias,cIdent,cEntidIni,cEntidFim,cMoeda,cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,aSelFil,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local cCampUSU		:= ""
Local cFieldQry		:= ""
Local cOrdQry		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CTU_DEBITO")
Local aStrSTRU		:= {}
Local nStruLen		:= 0   
Local nStr			:= 1
Local cQryFil	:= ""
Local cTmpCTUFil
Local cTmpIdeFil
Local cCpoFilQry  := ""

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil := .F.
DEFAULT aTmpFil	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CTU_FILIAL " + GetRngFil( aSelFil, "CTU", .T., @cTmpCTUFil )
	aAdd(aTmpFil, cTmpCTUFil)
Endif

DO CASE
CASE cIdent == "CTD"
	cFieldQry	:= " CTD_ITEM ITEM	,CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM	, CTD_DESC01 DESCIT01, CTD_CLASSE TIPOITEM	, CTD_ITSUP ITSUP, CTD_NORMAL ITNORMAL,"
	If CtbExDtFim("CTD") 
		cFieldQry += " CTD_DTEXSF CTDDTEXSF, "	
	EndIf
	cOrdQry		:= "CTD_ITEM"
	If !Empty( FwFilial("CTD") ) .and. !Empty( xFilial("CTU") ) 
		cCpoFilQry		:= "CTD_FILIAL"
	EndIf	
CASE cIdent == "CTT"
	cFieldQry	:= " CTT_CUSTO CUSTO	,CTT_RES CCRES	, CTT_DESC"+cMoeda+" DESCCC		, CTT_DESC01 DESCCC01, CTT_CLASSE TIPOCC	, CTT_CCSUP CCSUP, CTT_NORMAL CCNORMAL, "
	If CtbExDtFim("CTT") 
		cFieldQry += " CTT_DTEXSF CTTDTEXSF, "	
	EndIf	
	cOrdQry		:= "CTT_CUSTO"
	If !Empty( FwFilial("CTT") ) .and. !Empty( xFilial("CTU") )
		cCpoFilQry		:= "CTT_FILIAL"
	EndIf			
CASE cIdent == "CTH"
	cFieldQry	:= " CTH_CLVL CLVL	,CTH_RES CLVLRES, CTH_DESC"+cMoeda+" DESCCLVL	, CTH_DESC01 DESCCV01	, CTH_CLASSE TIPOCLVL	, CTH_CLSUP CLSUP, CTH_NORMAL CLNORMAL, "
	If CtbExDtFim("CTH") 
		cFieldQry += " CTH_DTEXSF CTHDTEXSF, "	
	EndIf	
	cOrdQry		:= "CTH_CLVL"
	If !Empty( xFilial("CTH") ) .and. !Empty( xFilial("CTU") )
		cCpoFilQry		:= "CTH_FILIAL"
	EndIf	
ENDCASE
                  

aAreaQry := GetArea()

cQuery := " SELECT "+cFieldQry
///////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cIdent)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////
	
cQuery += " 		(SELECT SUM(CTU_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
Else
	cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
Endif
cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
cQuery += " 			AND CTU_DATA <  '"+DTOS(dDataIni)+"' "
If !Empty(cCpoFilQry) 
	cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
EndIf
cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTDB, "  
If lImpAntLP
	cQuery += " 		(SELECT SUM(CTU_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
	Else
		cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
	cQuery += " 			AND CTU_DATA <  '"+DTOS(dDataIni)+"' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	Endif	
	cQuery += "				AND CTU_LP = 'Z' AND ((CTU_DTLP <> ' ' AND CTU_DTLP >= '"+DTOS(dDataLP)+"') OR (CTU_DTLP = '' AND CTU_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf
cQuery += " 		(SELECT SUM(CTU_CREDIT) "
cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
Else
	cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
Endif
cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
cQuery += " 			AND CTU_DATA <  '"+DTOS(dDataIni)+"' "
If !Empty(cCpoFilQry)
	cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
EndIf
cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTCR, "          
If lImpAntLP
	cQuery += " 	   (SELECT SUM(CTU_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
	Else
		cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
	cQuery += " 			AND CTU_DATA <  '"+DTOS(dDataIni)+"' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIF	
	cQuery += "				AND CTU_LP = 'Z' AND ((CTU_DTLP <> ' ' AND CTU_DTLP >= '"+DTOS(dDataLP)+"') OR (CTU_DTLP = '' AND CTU_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf
cQuery += " 		(SELECT SUM(CTU_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
Else
	cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
Endif
cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
If !Empty(cCpoFilQry)
	cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
EndIf		
cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
cQuery += "  SALDODEB, " 
If lImpAntLP
	cQuery += " 		(SELECT SUM(CTU_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
	Else
		cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
	cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIf				
	cQuery += "				AND CTU_LP = 'Z' AND ((CTU_DTLP <> ' ' AND CTU_DTLP >= '"+DTOS(dDataLP)+"') OR (CTU_DTLP = '' AND CTU_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 
EndIf
cQuery += " 		(SELECT SUM(CTU_CREDIT) "
cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
Else
	cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
Endif
cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
If !Empty(cCpoFilQry)
	cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
EndIf		
cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
cQuery += "  SALDOCRD "
If lImpAntLP
	cQuery += ", 		(SELECT SUM(CTU_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND CTU_IDENT	= '"+cIdent+"' "
	Else
		cQuery += " 			WHERE CTU_IDENT	= '"+cIdent+"' "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CTU_CODIGO	= ARQ."+cOrdQry+" "
	cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
	If !Empty(cCpoFilQry)		
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIf	
	cQuery += "				AND CTU_LP = 'Z' AND ((CTU_DTLP <> ' ' AND CTU_DTLP >= '"+DTOS(dDataLP)+"') OR (CTU_DTLP = '' AND CTU_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName(cIdent)+" ARQ	" 
cQuery += " 	WHERE "

If !lTodasFil
	If Len(aSelFil) > 0
		cQuery += " 	ARQ."+cIdent+"_FILIAL "+GetRngFil( aSelFil, cIdent, .T., @cTmpIdeFil )
		aAdd(aTmpFil, cTmpIdeFil)
	Else
	cQuery += " 	ARQ."+cIdent+"_FILIAL "+GetRngFil(aSelFil, cIdent, .T., @cTmpIdeFil )
	EndIf
Endif

cQuery += " 	AND ARQ."+cOrdQry+" BETWEEN '"+cEntidIni+"' AND '"+cEntidFim+"' "
cQuery += " 	AND ARQ."+cIdent+"_CLASSE = '2' "


If !Empty(aSetOfBook[1])										//// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ."+cIdent+"_BOOK LIKE '%"+aSetOfBook[1]+"%' "    //// FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif
cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "

If !lVlrZerado .And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += "  AND ((SELECT ROUND(SUM(CTU_DEBITO),2)-ROUND(SUM(CTU_CREDIT),2) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
	Else
		cQuery += " 			WHERE '"+cIdent+"' = CTU_IDENT "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
	cQuery += " 			AND CTU_DATA < '"+DTOS(dDataIni)+"' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIF
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CTU_DEBITO) "
	cQuery += " 			FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
	Else
		cQuery += " 			WHERE '"+cIdent+"' = CTU_IDENT "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "            
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
	cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIf			
	cQuery += " 			AND CTU.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CTU_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CTU")+" CTU "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
	Else
		cQuery += " 			WHERE '"+cIdent+"' = CTU_IDENT "
	Endif
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "            
	cQuery += " 			AND CTU_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
	cQuery += " 			AND CTU_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
	If !Empty(cCpoFilQry)
		cQuery += " 			AND CTU_FILIAL = ARQ."+cCpoFilQry+" "
	EndIF			
	cQuery += " 			AND CTU.D_E_L_E_T_ = '')<> 0 )"	
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	    

If cIdent == "CTT" .And. CtbExDtFim("CTT") 
	TcSetField("TRBTMP","CTTDTEXSF","D",8,0)	    
ElseIf cIdent == "CTD" .And. CtbExDtFim("CTD") 
	TcSetField("TRBTMP","CTDDTEXSF","D",8,0)	    
ElseIf cIdent == "CTH".And. CtbExDtFim("CTH") 
	TcSetField("TRBTMP","CTHDTEXSF","D",8,0)	    
EndIf

If lImpAntLP
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
EndIf

RestArea(aAreaQry)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbCTUSup  ³Autor  ³ Simone Mie Sato       ³ Data ³ 12.09.03 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas                                   			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbCTUSup() 															 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbCTUSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cIdent)							
		
Local aSaveArea	:= GetArea()				
Local cDesc		:= ""
Local cCodEnt	:= ""
Local cCodEntSup:= ""
Local cEntidSup	:= ""
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0
Local nMovimento:= 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nsaldoAtuC:= 0
Local nReg   	:= 0
Local nRegTmp	:= 0
Local nTamDesc	:= 0
Local nMeter	:= 0
Local cTipoEnt	:= ""

Do Case
Case cIdent == 'CTT'   
	cCodEnt		:= 'CUSTO'
	cCodEntSup	:= 'CCSUP'
	nTamDesc	:= Len(CriaVar("CTT->CTT_DESC"+cMoeda)) 
	cTipoEnt	:= 'TIPOCC'
Case cIdent=='CTD'     
	cCodEnt		:= 'ITEM'
	cCodEntSup  := 'ITSUP'
	nTamDesc	:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))	 
	cTipoEnt	:= 'TIPOITEM'
Case cIdent =='CTH'    
	cCodEnt		:= 'CLVL'
	cCodEntSup  := 'CLSUP'     
	nTamDesc	:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))  
	cTipoEnt	:= 'TIPOCLVL'
EndCase

// Grava sinteticas
dbSelectArea("cArqTmp")	
DbSeek(xFilial(cIdent))
If ValType(oMeter) == "O"
	oMeter:SetTotal(("cArqTmp")->(RecCount()))
	oMeter:Set(0)
EndIf

dbGoTop()   

While!Eof()
	If  &( "cArqTmp->" + cTipoEnt ) == '2'
                                                
		nSaldoAnt:= SALDOANT
		nSaldoAtu:= SALDOATU
		nSaldoDeb:= SALDODEB
		nSaldoCrd:= SALDOCRD   
		nMovimento:= MOVIMENTO
		nSaldoAntD := SALDOANTDB
		nSaldoAntC := SALDOANTCR	
		nSaldoAtuD := SALDOATUDB
		nsaldoAtuC := SALDOATUCR

		nRegTmp := Recno()  
	
		dbSelectArea(cIdent)
		dbSetOrder(1)      
		cEntidSup := &("cArqTmp->"+cCodEntSup)

		If Empty(cEntidSup)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cIdent)
		EndIf		

		MsSeek(xFilial()+ &("cArqTmp->"+cCodEntSup))
		
		While !Eof() .And. &(cIdent+"_FILIAL") == xFilial(cIdent)
	  
			cDesc := &(cIdent+"_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := &(cIdent+"_DESC01")
			Endif			
	
			dbSelectArea("cArqTmp")
			dbSetOrder(1)    
			  
		If ! MsSeek(cEntidSup)

				dbAppend()
				If cIdent == 'CTT'
					Replace CUSTO   	With cEntidSup
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE
					Replace CCSUP 		With CTT->CTT_CCSUP					
					Replace CCRES		With CTT->CTT_RES				
				ElseIf cIdent == 'CTD'
					Replace ITEM 		With cEntidSup
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP					
					Replace ITEMRES		With CTD->CTD_RES				
				ElseIf cIdent == 'CTH'
					Replace CLVL 	 With cEntidSup
					Replace DESCCLVL With cDesc
					Replace TIPOCLVL With CTH->CTH_CLASSE
					Replace CLSUP	 With CTH->CTH_CLSUP 
					Replace CLVLRES	 With CTH->CTH_RES				
				EndIf						
				Replace FILIAL	 With cFilAnt
	   		EndIf				
       
			Replace	 SALDOANT With SALDOANT + nSaldoAnt
			Replace  SALDOANTDB With SALDOANTDB + nSaldoAntD
			Replace  SALDOANTCR	With SALDOANTCR + nSaldoAntC		
			Replace  SALDOATU With SALDOATU + nSaldoAtu
			Replace  SALDOATUDB	With SALDOATUDB	+ nSaldoAtuD
			Replace  SALDOATUCR	With SALDOATUCR + nsaldoAtuC		
			Replace  SALDODEB With SALDODEB + nSaldoDeb
			Replace  SALDOCRD With SALDOCRD + nSaldoCrd
		
			If !lNImpMov
				Replace MOVIMENTO With MOVIMENTO + nMovimento
			Endif 
	  
			cEntidSup := &("cArqTmp->"+cCodEntSup)
			If Empty(cEntidSup)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cIdent)
				Exit                     						
			EndIf		
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea(cIdent)
			MsSeek(xFilial()+ cEntidSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nRegTmp) 
	Endif
	dbSkip()  
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"	
	   		oMeter:Set(nMeter)		
  		EndIf
	EndIf
EndDo

RestArea(aSaveArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXSAL   ºAutor  ³Microsiga           º Data ³  06/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SupCmpCt7(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContaFim,cEntidIni,cEntidFim,cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,nDivide,lVariacao0,lCt1Sint)
                                             
Local aSaveArea := GetArea()
					
Local cEntid
Local cContaSup
Local cDesc
Local cMascara  := aSetOfBook[2] //VERIFICAR
Local cCodEnt	:= ""
Local cCusIni	:= ""
Local cCusFim	:= ""
Local cItemIni	:= ""
Local cItemFim	:= ""
Local cCodRes	:= ""
Local cCodEntRes:= ""              
Local cTipoEnt	:= ""                  
Local cCodTpEnt := ""
Local cDescEnt	:= ""
Local cQuery 	:= ""
Local cFilCT1	:= ""
Local cFilEntd	:= ""
Local cFilEnt	:= ""
Local cCondCT1	:= ""     
Local cCondFil	:= ""
Local cCondEnt	:= ""                        
Local cCadAlias	:= ""                        
Local cOrderBy	:= ""
Local cSelect	:= ""          
Local cContaEnt	:= ""                           
Local cChave	:= ""
Local nMeter	:= 0

Local nPos		:= 0
Local nDigitos	:= 0
Local nRegTmp   := 0
Local nMovimen01:= 0 
Local nMovimen02:= 0	
Local nOrder1	:= 0                                  
Local nOrder2	:= 0
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM")) 
Local nTamCta	:= Len(CriaVar("CT1_CONTA"))
Local nMin		:= 0	
Local nMax		:= 0      
Local nVariacao	:= 0      
Local nMovSld1	:= 0
Local nMovSld2	:= 0

Local bCond1	:= {||.F.}
Local bCond2	:= {||.F.}
                 
Local oProcess

DEFAULT lCt1Sint := .T.			//// SE DEVE CALCULAR AS SINTÉTICAS SIM/NAO


lVariacao0	:= Iif(lVariacao0 == Nil,.T.,lVariacao0)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

//oMeter:nTotal := &(cAlias)->(RecCount())

// Verifica Filtragem por Segmento da  Conta

If !lCt1Sint
	RestArea(aSaveArea)	/// SE NÃO DEVE CALCULAR AS SINTETICAS ABORTA
	Return
Endif

// Grava contas sinteticas
dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
dbGoTop()  

While!Eof()                                 
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	  		oMeter:Set(nMeter)				
	  	EndIf
	EndIf
	nMovim01	:= MOVIMENTO1
	nMovim02	:= MOVIMENTO2
	nRegTmp 	:= Recno()   
	   
	If cAlias == 'CT3' 
		cEntid 	 := cArqTmp->CUSTO
		cCodRes	 := cArqTmp->CCRES
		cTipoEnt := cArqTmp->TIPOCC
		cDescEnt := cArqTmp->DESCCC
	ElseIf cAlias == 'CT4'      	
		cEntid 	 := cArqTmp->ITEM
		cCodRes	 := cArqTmp->ITEMRES
		cTipoEnt := cArqTmp->TIPOITEM
		cDescEnt := cArqTmp->DESCITEM
	ElseIf cAlias == 'CTI'
		cEntid 	 := cArqTmp->CLVL
		cCodRes	 := cArqTmp->CLVLRES
		cTipoEnt := cArqTmp->TIPOCLVL
		cDescEnt := cArqTmp->DESCCLVL
	EndIf
	
	dbSelectArea("CT1")	
	dbSetOrder(1)      
	cContaSup := cArqTmp->CONTA
	MsSeek(xFilial("CT1")+ cContaSup)
	If Empty(CT1->CT1_CTASUP)
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea("CT1")
	EndIf		

	cContaSup := CT1->CT1_CTASUP
	MsSeek(xFilial("CT1")+ cContaSup)
		
	While !Eof() .And. CT1->CT1_FILIAL == xFilial()

		cDesc := &("CT1->CT1_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := CT1->CT1_DESC01
		Endif
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      

		If !MsSeek(cEntid+cContaSup)
			RecLock("cArqTMP",.T.)
			Replace CONTA		With cContaSup	
			Replace DESCCTA 	With cDesc
			Replace TIPOCONTA	With CT1->CT1_CLASSE
			Replace CTARES		With CT1->CT1_RES
			If cAlias == 'CT3'
				Replace CUSTO With cEntid		 
				Replace CCRES With cCodRes
				Replace TIPOCC With cTipoEnt
				Replace DESCCC With cDescEnt
			ElseIf cAlias == 'CT4'
			    Replace ITEM With cEntid
			    Replace ITEMRES With cCodRes
			    Replace TIPOITEM With cTipoEnt
			    Replace DESCITEM With cDescEnt
			ElseIf cAlias == 'CTI'
				Replace CLVL With cEntid
				Replace CLVLRES With cCodRes  
				Replace TIPOCLVL With cTipoEnt
				Replace DESCCLVL WITH cDescEnt
			EndIf
			Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
			Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		Else
			RecLock("cArqTMP",.F.)		
			Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
			Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		Endif
		
		dbSelectArea("CT1")
		cContaSup := CT1->CT1_CTASUP
		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
			Exit
		EndIf		
		
		cArqTMP->(MsUnlock())
		
		MsSeek(xFilial()+cContaSup)

		dbSelectArea("cArqTmp")
		dbGoto(nRegTmp)
		dbSelectArea("CT1")
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXSAL   ºAutor  ³Microsiga           º Data ³  06/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±           
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SupCmpEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni,cEntidFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,;
					cSegmento,cSegIni,cSegFim,cFiltSegm,cAlias,;
					lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,;
					nDivide,lVariacao0,nGrupo,bVariacao,cIdent,lCt1Sint,aSelFil,lTodasFil)
					
Local aSaveArea 	:= GetArea()

Local cDesc
Local cMascara		:= ""
Local cSepara		:= ""

Local nPos			:= 0
Local nDigitos		:= 0
Local nRegTmp   	:= 0
Local nTamDesc		:= ""
Local nMovSld1		:= 0
Local nMovSld2		:= 0
Local nColuna1		:= 0
Local nColuna2		:= 0
Local nMeter		:= 0

Local oProcess
Local dMinSld1 := cTod("")
Local dMinSld2 := cTod("")

Local aSldAnt1 := {}
Local	aSldAnt2 := {}       

Local lAtSldCmp := Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.) 
Local cMensagem := OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 			

#IFDEF TOP
	Local nMin			:= 0
	Local nMax			:= 0 
#ENDIF


DEFAULT lCt1Sint := .T.
DEFAULT aSelFil   := {}
DEFAULT lTodasFil := .F.

lVariacao0	:= Iif(lVariacao0 == Nil,.T.,lVariacao0)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

If cAlias	== 'CT7'
	If !Empty(aSetOfBook[2])
		cMascara	:= aSetOfBook[2]
	EndIf
ElseIf cAlias	== 'CTU'
  		Do Case
  		Case cIdent == 'CTT'
	 		cMascara	:= aSetOfBook[6]			
	 		cOrigem		:= 'CT3'		
 		Case cIdent	== 'CTD'
	 		cMascara	:= aSetOfBook[7]			            		
	 		cOrigem		:= 'CT4'		
		Case cIdent == 'CTH'			
	 		cMascara	:= aSetOfBook[8]	   
	 		cOrigem		:= 'CTI'		
 		EndCase	
EndIf

	
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld1,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld1,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
		dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cTpSld2,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cTpSld2,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

If cAlias == 'CT7'
	
	If !lCt1Sint
		RestArea(aSaveArea)	/// SE NÃO DEVE CALCULAR AS SINTETICAS ABORTA
		Return
	Endif
		
	// Grava contas sinteticas

	dbSelectArea("cArqTmp")	
	If ValType(oMeter) == "O"	
		oMeter:SetTotal(cArqTmp->(RecCount()))
		oMeter:Set(0)
	EndIf
	dbGoTop()  

	While!Eof()                                 
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"    
			  	oMeter:Set(nMeter)				    
			EndIf
		EndIf
                                            
		nMovim01	:= MOVIMENTO1
		nMovim02	:= MOVIMENTO2
		If FieldPos("COLUNA_1") > 0
			nColuna1 := COLUNA_1
			nColuna2 := COLUNA_2
		Else
			nColuna1 := nColuna2 := 0.00
		Endif
		nRegTmp 	:= Recno()   
	
		dbSelectArea("CT1")
		dbSetOrder(1)
		MsSeek(xFilial()+cArqTmp->CONTA)	

		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
		EndIf
		
		cContaSup := CT1->CT1_CTASUP
		MsSeek(xFilial()+cContaSup)
	
		While !Eof() .And. CT1->CT1_FILIAL == xFilial()
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			If !MsSeek(cContaSup)
				RecLock("cArqTMP",.T.)
				Replace CONTA		With cContaSup
				Replace DESCCTA		With cDesc
				Replace TIPOCONTA	With CT1->CT1_CLASSE
				Replace CTARES    	With CT1->CT1_RES
				Replace NORMAL   	With CT1->CT1_NORMAL
				Replace GRUPO		With CT1->CT1_GRUPO
			Else
				RecLock("cArqTMP",.F.)
			EndIf    

			Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
			Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		
			If nColuna1 # 0
				Replace COLUNA_1 With COLUNA_1 + nColuna1
			Endif
		   		
			If nColuna2 # 0
				Replace COLUNA_2 With COLUNA_2 + nColuna2
			Endif
		   		
			If bVariacao <> Nil
				Eval(bVariacao)
			Endif		
		
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf		
			cArqTMP->(MsUnlock())
			MsSeek(xFilial()+cContaSup)      		
		EndDo

		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		dbGoTo(nRegTmp)
		dbSkip()
	EndDo	
		
ElseIf cAlias == 'CTU'
	//Verificar se tem algum saldo a ser atualizado
	If cIdent = 'CTT'                                                                      
		Ct360Data('CT3','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)  
		Ct360Data('CT3','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	ElseIf cIdent = 'CTD'
		Ct360Data('CT4','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)  
		Ct360Data('CT4','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	Else                                                                                                     
		Ct360Data('CTI','CTU',@dMinSld1,lCusto,lItem,cFilDe,cFilAte,cTpSld1,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil) 
		Ct360Data('CTI','CTU',@dMinSld2,lCusto,lItem,cFilDe,cFilAte,cTpSld2,cMoeda,cMoeda,,,,,,,,,,cFilAnt,,aSelFil,lTodasFil)
	EndIf

	//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
	//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
	//tabelas de saldos compostos.
	If lAtSldCmp 	//Se atualiza saldos compostos no relatorio
		If !Empty(dMinSld1)                            				
			oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld1,cMoeda,dDataIni,cOrigem,dMinSld1,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
			oProcess:Activate()                                 	
		EndIf
		If !Empty(dMinSld2)
			oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cTpSld2,cMoeda,dDataIni,cOrigem,dMinSld2,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt,aSelFil,lTodasFil)},"","",.F.)
			oProcess:Activate()				
		EndIf
	Else
		If (!Empty(dMinSld1) .Or. !Empty(dMinSld2)) .and. ( dDataIni >= dMinData .OR. dMinData <= dDataFim )
			cMensagem	:= STR0016
			cMensagem	+= STR0017
			MsgInfo(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
										  					//atraves da rotina de saldos compostos	
			Return
		EndIf    
	EndIf

	Do Case
	Case cIdent == 'CTT'   
		cCodEnt		:= 'CUSTO'
		cCodEntSup	:= 'CCSUP'
		nTamDesc	:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
	Case cIdent=='CTD'     
		cCodEnt		:= 'ITEM'
		cCodEntSup  := 'ITSUP'
		nTamDesc	:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))	
	Case cIdent =='CTH'    
		cCodEnt		:= 'CLVL'
		cCodEntSup  := 'CLSUP'     
		nTamDesc	:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
	EndCase

	dbSelectArea(cIdent)
	dbSetOrder(1)
	MsSeek(xFilial()+cEntidIni,.T.)
	// Grava sinteticas
	dbSelectArea("cArqTmp")	
	If ValType(oMeter) == "O"	
		oMeter:SetTotal(cArqTmp->(RecCount()))
		oMeter:Set(0)
	EndIf
	dbGoTop()  

	While!Eof()                                 
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"	
	    		oMeter:Set(nMeter)				
	   		EndIf
   		EndIf
                                           
		nMovim01	:= MOVIMENTO1
		nMovim02	:= MOVIMENTO2
		If FieldPos("COLUNA_1") > 0
			nColuna1 := COLUNA_1
			nColuna2 := COLUNA_2
		Else
			nColuna1 := nColuna2 := 0.00
		Endif
		
		nRegTmp := Recno()  

		dbSelectArea(cIdent)
		dbSetOrder(1)      
		cEntidSup := &("cArqTmp->"+cCodEntSup)
		If Empty(cEntidSup)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cIdent)
		EndIf		
		MsSeek(xFilial()+ &("cArqTmp->"+cCodEntSup))
	
		While !Eof() .And. &(cIdent+"_FILIAL") == xFilial()
						
			cDesc := &(cIdent+"_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := &(cIdent+"_DESC01")
			Endif			
	
			dbSelectArea("cArqTmp")
			dbSetOrder(1)      
			If ! MsSeek(cEntidSup)
				RecLock("cArqTMP",.T.)
				If cIdent == 'CTT'
					Replace CUSTO   	With cEntidSup
					Replace DESCCC		With cDesc
					Replace TIPOCC 		With CTT->CTT_CLASSE
					Replace CCSUP 		With CTT->CTT_CCSUP					
					Replace CCRES		With CTT->CTT_RES				
				ElseIf cIdent == 'CTD'
					Replace ITEM 		With cEntidSup
					Replace DESCITEM	With cDesc
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP					
					Replace ITEMRES		With CTD->CTD_RES				
				ElseIf cIdent == 'CTH'
					Replace CLVL 	 With cEntidSup
					Replace DESCCLVL With cDesc
					Replace TIPOCLVL With CTH->CTH_CLASSE
					Replace CLSUP	 With CTH->CTH_CLSUP 
					Replace CLVLRES	 With CTH->CTH_RES				
				EndIf						
			Else
				RecLock("cArqTMP",.F.)
			EndIf				
			Replace	 MOVIMENTO1 With MOVIMENTO1 + nMovim01
			Replace  MOVIMENTO2 With MOVIMENTO2 + nMovim02
		
			If nColuna1 # 0
				Replace COLUNA_1 With COLUNA_1 + nColuna1
			Endif
	   		
			If nColuna2 # 0
				Replace COLUNA_2 With COLUNA_2 + nColuna2
			Endif
	   		
	   		If bVariacao <> Nil
				Eval(bVariacao)
			Endif
   	
			cEntidSup := &("cArqTmp->"+cCodEntSup)
			If Empty(cEntidSup)
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cIdent)
				Exit                     						
			EndIf		
			cArqTMP->(MsUnlock())
			
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea(cIdent)
			MsSeek(xFilial()+ cEntidSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nRegTmp)
		dbSkip()
	EndDo
EndIf
RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT7CompQry ³Autor  ³ Simone Mie Sato       ³ Data ³ 11.06.03 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para comparativo de conta x 6/12 meses                			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CT7CompQry()                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                     	               		 ³±±
±±³          ³ oText 	= Objeto oText                      	                	 ³±±
±±³          ³ oDlg  	= Objeto oDlg                       	                	 ³±±
±±³          ³ lEnd 	 = Acao do CodeBlock                 	                	 ³±±
±±³          ³ dDataIni  = Data Inicial                      	                	 ³±±
±±³          ³ dDataFim = Data Final                     	                 		 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±³          ³ aSetOfBook	= Array aSetOfBook             	                 		 ³±±
±±³          ³ cAlias    	= Alias a ser utilizado        	                 		 ³±±
±±³          ³ cIdent    	= Identficador                 	                 		 ³±±
±±³          ³ lImpAntLP	= Define se ira considerar apuracao de lucros/perdas	 ³±±
±±³          ³ dDataLP  	= Data de apuracao de lucros/perdas a ser considerado 	 ³±±
±±³          ³ lVlrZerado	= Define se ira imprimir os valores zerados.           	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT7CompQry(dDataIni,dDataFim,cTpSaldo,cMoeda,cContaIni,cContaFim,aSetOfBook,lVlrZerado,lMeses,aMeses,cString,cFILUSU,lImpAntLP,dDataLP,lAcum)                                                           

Local aSaveArea	:= GetArea()
Local cQuery	:= ""
Local nColunas	:= 0
Local aTamVlr	:= TAMSX3("CT7_DEBITO")
Local nStr		:= 1
Local lCT1EXDTFIM := CtbExDtFim("CT1") 
Local lCTBSldLP := ExistBlock("CTBSldLP")
DEFAULT lVlrZerado	:= .F.
DEFAULT lAcum		:= .F.


cQuery := " SELECT CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_DESC"+cMoeda+" DESCCTA,  	"
If lCT1EXDTFIM 
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
cQuery += " 	CT1_CLASSE TIPOCONTA, CT1_GRUPO GRUPO, CT1_CTASUP CTASUP, "

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////

If lMeses
	If lCTBSldLP
		cQuery += ExecBlock("CTBSldLP", .F.,.F., { lImpAntLP , dDataLP, aMeses , lAcum , cMoeda , cTpSaldo , 1 } )

	Else
		For nColunas := 1 to Len(aMeses)
			cQuery += " 	(SELECT SUM(CT7_CREDIT) - SUM(CT7_DEBITO) "
			cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
			cQuery += " 			WHERE CT7.CT7_FILIAL = '"+xFilial("CT7")+"' "
			cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
			cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
			cQuery += " 			AND CT7_TPSALD = '"+cTpSaldo+"' "
			If lAcum //.and. nColunas == 1/// SE FOR ACUMULADO, A PRIMEIRA COLUNA TERA O SALDO ATE O FINAL DO PERIODO
				cQuery += " 			AND CT7_DATA <= '"+DTOS(aMeses[nColunas][3])+"' "
			Else						/// AS DEMAIS COLUNAS SEMPRE SOMAM O MOVIMENTO NO PERIODO. (CALCULO NO RELATORIO)
				cQuery += " 			AND CT7_DATA BETWEEN '"+DTOS(aMeses[nColunas][2])+"' AND '"+DTOS(aMeses[nColunas][3])+"' "
			Endif
			If lImpAntLP .and. dDataLP >= aMeses[nColunas][2]
				cQuery += " AND CT7_LP <> 'Z' "
			Endif
	
			cQuery += " 			AND CT7.D_E_L_E_T_ = ' ') COLUNA"+Str(nColunas,Iif(nColunas>9,2,1))+" "
			
			If nColunas <> Len(aMeses)
				cQuery += ", "
			EndIf		
		Next
	Endif	
EndIf
	
cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "
	
If !Empty(aSetOfBook[1])										//// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif	
cQuery += " 	AND ARQ.D_E_L_E_T_ = ' ' "
  
If !lVlrZerado
	If lMeses
		If lCTBSldLP
			cQuery += ExecBlock("CTBSldLP", .F.,.F., { lImpAntLP , dDataLP, aMeses , lAcum , cMoeda , cTpSaldo , 2 } )

		Else
			cQuery += " 	AND ( "
			For nColunas := 1 to Len(aMeses)
				cQuery += "	(SELECT ROUND(SUM(CT7_CREDIT),2) - ROUND(SUM(CT7_DEBITO),2) "
				cQuery += " FROM "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CT7.CT7_FILIAL	= '"+xFilial("CT7")+"' "
				cQuery += " AND ARQ.CT1_CONTA	= CT7_CONTA "
				cQuery += " AND CT7_MOEDA = '"+cMoeda+"' "
				cQuery += " AND CT7_TPSALD = '"+cTpSaldo+"' "
				If lAcum 
					cQuery += " AND CT7_DATA <= '"+DTOS(aMeses[nColunas][3])+"' "			
				Else
					cQuery += " AND CT7_DATA BETWEEN '"+DTOS(aMeses[nColunas][2])+"' AND '"+DTOS(aMeses[nColunas][3])+"' "
				EndIf
				If lImpAntLP .and. dDataLP >= aMeses[nColunas][2]
					cQuery += " AND CT7_LP <> 'Z' "
				Endif
				cQuery += " 	AND CT7.D_E_L_E_T_ = ' ') <> 0 "
				If nColunas <> Len(aMeses)
					cQuery += " 	OR "
				EndIf
			Next
			cQuery += " ) "
		Endif
	EndIf
Endif
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif	

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
If lMeses
	For nColunas := 1 to Len(aMeses)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next                                                                                           
	If lCT1EXDTFIM 
		TcSetField("TRBTMP","CT1DTEXSF","D",8,0)	
		TCSetField("TRBTMP","CT1_DTEXSF","D",8,0)	
 		TCSetField("TRBTMP","CT1_DTEXIS","D",8,0)
		TCSetField("TRBTMP","CT1_DTBLIN","D",8,0)
		TCSetField("TRBTMP","CT1_DTBLFI","D",8,0)
	EndIf
EndIf


RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SupCompCt7 ³Autor  ³ Simone Mie Sato       ³ Data ³ 12.06.03 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao das contas superiores nos comparativos.(TOP CONNECT)			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SupCompCT7()                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                     	               		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SupCompCt7(oMeter,lMeses,aMeses,cMoeda,cTpVlr)

Local nTotVezes		:= 0                     
Local nVezes		:= 0
Local nReg			:= 0
Local cContaSup		:= ""               
Local cDesc			:= ""
Local aMovimento	:= {}
Local nMeter		:= 0
Local aTamVlr	:= TAMSX3("CT7_DEBITO")

If lMeses	//Se for Comparativo por Mes
	nTotVezes := Len(aMeses)
EndIf

// Grava contas sinteticas
dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
dbGoTop()  

While!Eof()          
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)
	  	EndIf
	EndIf
	nReg	:= Recno()   
	cContaSup := cArqTmp->CTASUP
	// Grava contas sinteticas		
	If Empty(cArqTmp->CTASUP)
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
	EndIf		       

	For nVezes := 1 to nTotVezes	
		AADD(aMovimento,&("COLUNA"+Alltrim(Str(nVezes,2))))
	Next
	
	dbSelectArea("CT1")
	dbSetOrder(1)
	MsSeek(xFilial()+cContaSup)
		
	While !Eof() .And. CT1->CT1_FILIAL == xFilial()

		cDesc := &("CT1->CT1_DESC"+cMoeda)
		If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
			cDesc := CT1->CT1_DESC01
		Endif
	
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		If !MsSeek(cContaSup)
			dbAppend()
			Replace CONTA		With cContaSup
			Replace DESCCTA		With cDesc
			Replace TIPOCONTA	With CT1->CT1_CLASSE
			Replace CTARES    	With CT1->CT1_RES
			Replace NORMAL   	With CT1->CT1_NORMAL
			Replace GRUPO		With CT1->CT1_GRUPO
			Replace CTASUP		With CT1->CT1_CTASUP
		Else
			
		EndIf      
		                         
		For nVezes := 1 to nTotVezes
//			If cTpVlr == 'M'         				 									
				Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])								
//			EndIf
	   	Next
			
		dbSelectArea("CT1")
		cContaSup := CT1->CT1_CTASUP
		If Empty(CT1->CT1_CTASUP)
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea("CT1")
			Exit                            
		EndIf		
		MsSeek(xFilial()+cContaSup)
	EndDo  		
	aMovimento	:= {}    	
	dbSelectArea("cArqTmp")
	dbGoTo(nReg)
	dbSkip()
EndDo	
                   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SupCompEnt  Autor ³ Simone Mie Sato       ³ Data ³ 09.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Balancetes Entidade1/Entidade2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpO2 = Objeto oText                                       ³±±
±±³          ³ ExpO3 = Objeto oDlg                                        ³±±
±±³          ³ ExpL1 = lEnd                                               ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC1 = Conta Inicial                                      ³±±
±±³          ³ ExpC2 = Conta Final                                        ³±±
±±³          ³ ExpC3 = Classe de Valor Inicial                            ³±±
±±³          ³ ExpC4 = Classe de Valor Final                              ³±±
±±³          ³ ExpC5 = Moeda		                                      ³±±
±±³          ³ ExpC6 = Saldo	                                          ³±±
±±³          ³ ExpA1 = Set Of Book	                                      ³±±
±±³          ³ ExpN1 = Tamanho da descricao da conta	                  ³±±
±±³          ³ ExpC7 = Ate qual segmento sera impresso (nivel)			  ³±±
±±³          ³ ExpC8 = Filtra por Segmento		                          ³±±
±±³          ³ ExpC9 = Segmento Inicial		                              ³±±
±±³          ³ ExpC10= Segmento Final  		                              ³±±
±±³          ³ ExpC11= Segmento Contido em  	                          ³±±
±±³          ³ ExpL12= Se imprime total acumulado	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                      
Function SupCompEnt(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClvl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,;
				cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,lEntid,aEntid)
				         
Local aSaveArea 	:= GetArea()
Local cMascara1 	:= ""
Local cMascara2		:= ""
Local nPos			:= 0
Local nDigitos		:= 0
Local cEntid1		:= ""	//Codigo da Entidade Principal
Local cEntid2   	:= "" 	//Codigo da Entidade do Corpo do Relatorio              
local nSaldoAnt 	:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAtu 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nRegTmp   	:= 0
Local nOrder		:= 0
Local cChave		:= ""
Local bCond1		:= {||.F.}
Local bCond2		:= {||.F.}
Local cCadAlias1	:= ""	//Alias do Cadastro da Entidade Principal
Local cCadAlias2	:= ""	//Alias do Cadastro da Entidade que sera impressa no corpo.
Local cCodEnt1		:= ""	//Codigo da Entidade Principal
Local cCodEnt2		:= ""	//Codigo da Entidade que sera impressa no corpo do relat.
Local cDesc1		:= ""
Local cDesc2		:= ""
Local cDescEnt		:= ""
Local cDescEnt1		:= ""	//Descricao da Entidade Principal                           
Local cDescEnt2		:= ""	//Descricao da Entidade que sera impressa no corpo.                          
Local cCodSup1		:= ""	//Cod.Superior da Entidade Principal
Local cCodSup2		:= ""	//Cod.Superior da Entidade que sera impressa no corpo.
Local nRecno1		:= ""
Local nRecno2		:= ""
Local cEntidSup		:= ""
Local nTamDesc1		:= ""
Local nTamDesc2		:= ""
Local cOrigem		:= ""
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local dMinData	                                      
Local nTotVezes		:= 0
Local aMovimento	:= {0,0,0,0,0,0}
Local nMeter		:= 0
Local nVezes		:= 1 

DEFAULT lEntid 		:= .F.
DEFAULT aEntid		:= {}

lFiliais			:= Iif(lFiliais == Nil,.F.,lFiliais)
aFiliais			:= Iif(aFiliais==Nil,{},aFiliais)	
lMeses				:= Iif(lMeses == NIl, .F.,lMeses)
aMeses				:= Iif(aMeses==Nil,{},aMeses)
nDivide 			:= Iif(nDivide == Nil,1,nDivide)
lVlrZerado			:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)

If lFiliais	//Se for Comparativo por Filiais
	nTotVezes := Len(aFiliais)		
Else
	If lMeses	//Se for Comparativo por Mes
		nTotVezes := Len(aMeses)
	Else 
		If lEntid	//// se for comparativo x 6 entidades (em parâmetro)
			nTotVezes := Len(aEntid)
		Endif
	EndIf
Endif

Do Case                  
Case cAlias == 'CT3'
	If cHeader == 'CTT'
//nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CT1'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'CONTA'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'CTASUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[5]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CT1->CT1_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"		
	EndIf
Case cAlias == 'CTV'     
	cOrigem		:= 'CT4'	
	If cHeader == 'CTT'		//Se for C.Custo/Item
		nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'ITEM'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"
		
	ElseIf cHeader == 'CTD' 	//Se for Item/C.Custo                              	
		nOrder 		:= 1	
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'ITEM' 
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'ITSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item	
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))	
		cDescEnt	:= "DESCITEM"
	EndIf	
Case cAlias == 'CTW'	
	cOrigem		:= 'CTI'	
	If cHeader == 'CTH'//Se for Cl.Valor/C.Custo
		nOrder 		:= 1      
		cCadAlias1	:= 'CTH'	
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'CLVL'  
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'CLSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Classe de Valor
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTT'//Se for C.Custo/Cl.Valor
		nOrder 		:= 2      
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTH'			
		cCodEnt1	:= 'CUSTO'  
		cCodEnt2	:= 'CLVL'
		cCodSup1  	:= 'CCSUP'
		cCodSup2	:= 'CLSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[8]	//Mascara da Classe de Valor	
		nTamDesc1	:=	Len(CriaVar("CTT->CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))		
		cDescEnt	:= "DESCCC"		
	EndIf
Case cAlias == 'CTX'   
	cOrigem		:= 'CTI'	 
	If cHeader == 'CTH'//Se for Cl.Valor/Item
		nOrder 		:= 2      
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
	ElseIf cHeader == 'CTD'//Se for Item/Cl.Valor
		nOrder		:= 1
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTH'
		cCodEnt1	:=	'ITEM'
		cCodEnt2	:=	'CLVL'
		cCodSup1  	:=	'ITSUP'
		cCodSup2	:=	'CLSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item Contab.
		cMascara2	:= aSetOfBook[8]	//Mascara da Cl.Valor
		nTamDesc1	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))				
		cDescEnt	:= "DESCITEM"		
	EndIf

Case cAlias == 'CTD'     //// CASO SEJA INVERTIDO O cHeader x cAlias
	cOrigem		:= 'CT4'	

	If cHeader == 'CTV'		//Se for C.Custo/Item
		cInd	:= "ITEM+CUSTO"
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO'
		cCodEnt2	:= 'ITEM' 
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item	
		nTamDesc1	:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))	
		nTamDesc2	:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))
		cDescEnt	:= "DESCCC"
	ElseIf cHeader == 'CTX' 	//Se for Item x Classe de Valor                              	
		cInd	:= "ITEM+CLVL"
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH->CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD->CTD_DESC"+cMoeda))				
		cDescEnt	:= "DESCCLVL"		
	EndIf

	/*
	dbSelectArea("cArqTMP")
	aAreaTMP := GetArea()
                                          
	cArqTrb3:= CriaTrab(NIL,.F.)
	IndRegua("cArqTMP",cArqTrb3,cInd,,,OemToAnsi(STR0001)) //"Selecionando Registros..."
	dbSelectArea("cArqTMP")
	dbSetIndex(cArqTrb3+OrdBagExt())	
	nOrder 		:= RetIndex("cArqTMP") + 1

	dbSetOrder(nOrder)	     	

	dbSelectArea("cArqTMP")
	RestArea(aAreaTMP)*/

EndCase

cChave 		:= xFilial(cAlias)+cMoeda+cSaldos+cEntidIni1+cEntidIni2+dtos(dDataIni)
//bCond		:= {||&(cAlias+"->"+cAlias+"_FILIAL") == xFilial(cAlias) .And.	&(cAlias+"->"+cAlias+"_"+cCodEnt1) >= cEntidIni1 .And. &(cAlias+"->"+cAlias+"_"+cCodEnt1) <= cEntidFim1 }
bCond1		:= {||&(cCadAlias1+"->"+cCadAlias1+"_FILIAL") == xFilial(cCadAlias1) .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) >= cEntidIni1 .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) <= cEntidFim1 }
bCond2		:= {||&(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial(cCadAlias2) .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) >= cEntidIni2 .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) <= cEntidFim2 }

/*
//Verificar se tem algum saldo a ser atualizado
Ct360Data(cOrigem,,@dMinData,lCusto,lItem,cFilDe,cFilAte,cSaldos,cMoeda,cMoeda,,,,,,,,,,cFilAnt)

//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
//tabelas de saldos compostos.

If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos
	oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,cAlias,cSaldos,cMoeda,dDataIni,cOrigem,dMinData,cFilDe,cFilAte,lCusto,lItem,lClVl,lAtSldBase,,,cFilAnt)},"","",.F.)
	oProcess:Activate()	
Else		//Se nao atualiza os saldos compostos, somente da mensagem
	If !Empty(dMinData)
		MsgAlert(OemToAnsi(cMensagem))	//Os saldos compostos estao desatualizados...Favor atualiza-los					
		Return							//atraves da rotina de saldos compostos	
	EndIf    
EndIf
*/
// Grava sinteticas
dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
dbGoTop()  

While!Eof()                                                                         
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
   			oMeter:Set(nMeter)
	  	EndIf
	EndIf

	nRegTmp := Recno()      
	aMovimento	:= {}
	For nVezes	:= 1 to nTotVezes
		Aadd(aMovimento, 0)               				
	Next
	
	For nVezes := 1 to nTotVezes
		aMovimento[nVezes] := &("COLUNA"+Alltrim(Str(nVezes,2)))	     
	Next
	
	dbSelectArea(cCadAlias2)
	dbSetOrder(1)      
	If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
		dbSelectArea("cArqTmp")
		Replace NIVEL1 With .T.
		dbSelectArea(cCadAlias2)
	EndIf		
	MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
		
	While !Eof() .And. &(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial()

		cEntid1	 := &("cArqTmp->"+cCodEnt1)
		cDesc1	 := &("cArqTmp->"+cDescEnt)
		cEntSup2 := &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2)
								
		cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
		cDesc2		:= &(cDescEnt2+cMoeda)			        
		If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada		
			cDesc2	:= &(cDescEnt2+"01")
		Endif

		If lEntid									/// SE FOR ENTIDADE X 6 CODIGOS DE ENTIDADE
			cSeek 		:= cEntSup2//cEntid1		/// PROCURA SOMENTE A ENTIDADE SUPERIOR POIS PODE NÃO ESTAR AMARRADO A 1ª ENTIDADE
		Else
			cSeek 		:= cEntid1+cEntSup2
		Endif
		
		dbSelectArea(cCadAlias1)
		dbSetOrder(1)
		MsSeek(xFilial(cCadAlias1)+cEntid1)
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)      
		If !MsSeek(cSeek)
			RecLock("cArqTmp",.T.)
			Do Case
			Case cAlias == 'CT3'
				If cHeader == 'CTT'
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace CONTA		With cEntSup2
					Replace DESCCTA 	With cDesc2
					Replace TIPOCONTA	With CT1->CT1_CLASSE
					Replace CTASUP 		With CT1->CT1_CTASUP	
					Replace CTARES 		With CT1->CT1_RES				
					Replace GRUPO 		With CT1->CT1_GRUPO
				EndIf
			Case cAlias == 'CTV'      
				If cHeader	== 'CTT'	//Se for Centro de Custo/Item
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace ITEM 		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES			
				ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
					Replace ITEM 		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
				EndIf			
			Case cAlias == 'CTW'
				If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
					Replace CLVL    	With cEntid1
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace CUSTO   	With cEntSup2
					Replace DESCCC		With cDesc2
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
				ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES				                        	
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				EndIf
			Case cAlias == 'CTX'                   
				If cHeader == 'CTH'	//Se for Cl.Valor/Item
					Replace CLVL    	With cEntid1 
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace ITEM		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
					Replace ITEM		With cEntid1
					Replace DESCITEM	With cDesc1
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
					Replace CLVL    	With cEntSup2
					Replace DESCCLVL	With cDesc2
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES			
				Endif
				
			Case cAlias == 'CTD'		/// Se for cHeader x cAlias invertido
				If cHeader	== 'CTV'		//Se for Item x C.Custo
					Replace CUSTO   	With cEntid1
					Replace DESCCC		With cDesc1
					Replace TIPOCC 		With CTT->CTT_CLASSE			
					Replace CCSUP 		With CTT->CTT_CCSUP	
					Replace CCRES		With CTT->CTT_RES	
					Replace ITEM 		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES			
				ElseIf cHeader	== 'CTX'	//Se for ITEM X Cl.Valor
					Replace CLVL    	With cEntid1 
					Replace DESCCLVL	With cDesc1
					Replace TIPOCLVL 	With CTH->CTH_CLASSE
					Replace CLSUP    	With CTH->CTH_CLSUP
					Replace CLVLRES		With CTH->CTH_RES
					Replace ITEM		With cEntSup2
					Replace DESCITEM	With cDesc2
					Replace TIPOITEM 	With CTD->CTD_CLASSE
					Replace ITSUP  		With CTD->CTD_ITSUP		
					Replace ITEMRES		With CTD->CTD_RES					
				EndIf
			EndCase
		Else
			RecLock("cArqTmp",.F.)
		EndIf    
		
		For nVezes := 1 to nTotVezes
			If cTpVlr == 'M'
				Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
			EndIf
    	Next
		
		dbSelectArea(cCadAlias2)
		If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2))
			dbSelectArea("cArqTmp")
			Replace NIVEL1 With .T.
			dbSelectArea(cCadAlias2)
			Exit                     						
		EndIf		

		dbSelectArea(cCadAlias2)
		MsSeek(xFilial(cCadAlias2)+ &("cArqTmp->"+cCodSup2))
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
EndDo
RestArea(aSaveArea)

Return				


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT7CmpQry ºAutor  ³Marcos S. Lobo      º Data ³  06/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Alias TRBTMP através de query com a composição de º±±
±±º          ³saldos por conta                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT7CmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT7_DEBITO")
Local nStr			:= 1

DEFAULT lVariacao0	:= .F.

aAreaQry := GetArea()

	cQuery := " 	 SELECT CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_DESC"+cMoeda+" DESCCTA, "
	cQuery += "   	 	CT1_CLASSE TIPOCONTA, CT1_GRUPO GRUPO,                                                 "

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////

	cQuery += " 		(SELECT SUM(CT7_CREDIT) - SUM(CT7_DEBITO) "
	cQuery += "  			 	FROM "+RetSqlName("CT7")+" CT7                                                 "
	cQuery += "   			WHERE CT7_FILIAL = '"+xFilial("CT7")+"'											   " 	
	If cTpSld1 == cTpSld2					/// Compatibilização com CTBR380 CodeBase (Se saldo1 = saldo 2 então é comparativo de moedas)
		cQuery += "    			AND CT7_DATA <= '"+DTOS(dDataFim)+"' "
	Else
		cQuery += "    			AND CT7_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	Endif

	cQuery += "   			AND CT7_CONTA	= ARQ.CT1_CONTA                                                        "
	If cTpSld1 == cTpSld2					/// Compatibilização com CTBR380 CodeBase (Se saldo1 = saldo 2 então é comparativo de moedas)
		cQuery += "   			AND CT7_MOEDA = '01' "    	
	Else
		cQuery += "   			AND CT7_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += "  			AND CT7_TPSALD = '"+cTpSld1+"'                                                               "
	cQuery += "   			AND CT7.D_E_L_E_T_ = '') MOVIMENTO1,                                    	       "

	cQuery += " 		(SELECT SUM(CT7_CREDIT) - SUM(CT7_DEBITO) "
	cQuery += "   			FROM "+RetSqlName("CT7")+" CT7                                                     "
	cQuery += "   			WHERE CT7_FILIAL	= '"+xFilial("CT7")+"'                                         "
	If cTpSld1 == cTpSld2					/// Compatibilização com CTBR380 CodeBase (Se saldo1 = saldo 2 então é comparativo de moedas)
		cQuery += "    			AND CT7_DATA <= '"+DTOS(dDataFim)+"' "
	Else
		cQuery += "    			AND CT7_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	Endif
	cQuery += "   			AND CT7_CONTA	= ARQ.CT1_CONTA                                                        "
	cQuery += "   			AND CT7_MOEDA = '"+cMoeda+"'                                                       "
	cQuery += "   			AND CT7_TPSALD = '"+cTpSld2+"'                                                     "
	cQuery += "   			AND CT7.D_E_L_E_T_ = '') MOVIMENTO2                                 	           "
	cQuery += "   	FROM "+RetSqlName("CT1")+" ARQ                                                             "
	cQuery += "   	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"'                                                "
	cQuery += "   	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"'				               "
	cQuery += "   	AND ARQ.CT1_CLASSE = '2'                                                                   "

	If !Empty(aSetOfBook[1])
		cQuery += "   	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "
	Endif
	
	cQuery += "   	AND ARQ.D_E_L_E_T_ = ''                                                                    "

	If !lVariacao0
		cQuery += "   	AND ((SELECT SUM(CT7_CREDIT) - SUM(CT7_DEBITO)                                           "
		cQuery += " 			 	FROM "+RetSqlName("CT7")+" CT7                                                 "
		cQuery += "   			 	WHERE CT7_FILIAL = '"+xFilial("CT7")+"'                                        "
		If cTpSld1 == cTpSld2					/// Compatibilização com CTBR380 CodeBase (Se saldo1 = saldo 2 então é comparativo de moedas)
			cQuery += "    			AND CT7_DATA <= '"+DTOS(dDataFim)+"' "
		Else
			cQuery += " 			 	AND CT7_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"'             "
		Endif
		cQuery += "   			 	AND CT7_CONTA	= ARQ.CT1_CONTA                                                    "
		cQuery += " 				AND CT7_MOEDA = '"+cMoeda+"'                                                   "
		cQuery += "   			 	AND CT7_TPSALD =  '"+cTpSld1+"'  	                                           "
		cQuery += " 				AND CT7.D_E_L_E_T_ = '') <> 0                                                  "
		cQuery += "   	OR  	(SELECT SUM(CT7_CREDIT) - SUM(CT7_DEBITO)                                          "
		cQuery += "  			 	FROM "+RetSqlName("CT7")+" CT7                                                 "
		cQuery += "   			 	WHERE CT7_FILIAL = '"+xFilial("CT7")+"'                                        "
		If cTpSld1 == cTpSld2					/// Compatibilização com CTBR380 CodeBase (Se saldo1 = saldo 2 então é comparativo de moedas)
			cQuery += "    			AND CT7_DATA <= '"+DTOS(dDataFim)+"' "
		Else
			cQuery += "  				AND CT7_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"'             "
		Endif
		cQuery += " 			 	AND CT7_CONTA	= ARQ.CT1_CONTA                                                    "
		cQuery += " 			  	AND CT7_MOEDA = '"+cMoeda+"'                                                   "
		cQuery += " 			 	AND CT7_TPSALD = '"+cTpSld2+"'                                                 "
		cQuery += " 			  	AND CT7.D_E_L_E_T_ = '') <> 0 )                                                "
	Endif

	cQuery := ChangeQuery(cQuery)

	If Select("TRBTMP") > 0
		dbSelectArea("TRBTMP")
		dbCloseArea()
	Endif
	
  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
  	TcSetField("TRBTMP","MOVIMENTO1","N",aTamVlr[1],aTamVlr[2])
  	TcSetField("TRBTMP","MOVIMENTO2","N",aTamVlr[1],aTamVlr[2])
  	

RestArea(aAreaQry)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT3CmpQry ºAutor  ³Marcos S. Lobo      º Data ³  06/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos C.Custo x  º±±
±±º          ³Conta Contabil                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT3CmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr	:= TAMSX3("CT7_DEBITO")
Local nStr			:= 1

DEFAULT lVariacao0	:= .F.

aAreaQry := GetArea()

	cQuery := " SELECT CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_DESC"+cMoeda+" DESCCTA,  	"	
	cQuery += " 	CTT_RES CCRES, CTT_DESC"+cMoeda+" DESCCC, CT1_CLASSE TIPOCONTA,CTT_CLASSE TIPOCC,  	"
	cQuery += " 	CTT_CCSUP CCSUP, CT1_GRUPO GRUPO, CT1_CTASUP SUPERIOR,"
	////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////
	
	cQuery += " 	(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE CT3_FILIAL = '"+xFilial("CT3")+"'  "
	cQuery += " 			AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSld1+"' "
	cQuery += "    			AND ARQ2.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') MOVIMENTO1, "
	cQuery += " 		(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE CT3_FILIAL	= '"+xFilial("CT3")+"' "
	cQuery += " 			AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSld2+"' "
	cQuery += " 			AND ARQ2.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') MOVIMENTO2 "
	cQuery += " 	FROM "+RetSqlName("CTT")+" ARQ, "+RetSqlName("CT1")+" ARQ2 "
	cQuery += " 	WHERE ARQ.CTT_FILIAL = '"+xFilial("CTT")+"' "
	cQuery += " 	AND ARQ.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 	AND ARQ.CTT_CLASSE = '2' "
	
	If !Empty(aSetOfBook[1])										//// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
		cQuery += " 	AND ARQ.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "    //// FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
	Endif
	
	cQuery += " 	AND ARQ2.CT1_FILIAL = '"+xFilial("CT1")+"' "
	cQuery += " 	AND ARQ2.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 	AND ARQ2.CT1_CLASSE = '2' "    

	If !Empty(aSetOfBook[1])										//// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
		cQuery += " 	AND ARQ2.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "    //// FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
	Endif

	cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
	cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "
 
	If !lVariacao0
		cQuery += " 	AND ( (SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO)			"
		cQuery += " 	FROM "+RetSqlName("CT3")+" CT3  			"
		cQuery += " 	WHERE CT3_FILIAL = '"+xFilial("CT3")+"'"
		cQuery += " 	AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
		cQuery += " 	AND ARQ.CTT_CUSTO	= CT3_CUSTO  			"
		cQuery += " 	AND CT3_MOEDA = '"+cMoeda+"' "
		cQuery += " 	AND CT3_TPSALD =  '"+cTpSld1+"' "
		cQuery += " 	AND ARQ2.CT1_CONTA	= CT3_CONTA  			"
		cQuery += " 	AND CT3.D_E_L_E_T_ = '') <> 0 "
		cQuery += " 	OR "
		cQuery += " 	(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) 			"
		cQuery += " 	FROM "+RetSqlName("CT3")+" CT3  			"
		cQuery += " 	WHERE CT3_FILIAL = '"+xFilial("CT3")+"'"			
		cQuery += " 	AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
		cQuery += " 	AND ARQ.CTT_CUSTO	= CT3_CUSTO  			"
		cQuery += " 	AND CT3_MOEDA = '"+cMoeda+"' "
		cQuery += " 	AND CT3_TPSALD = '"+cTpSld2+"' "
		cQuery += " 	AND ARQ2.CT1_CONTA	= CT3_CONTA  			"
		cQuery += " 	AND CT3.D_E_L_E_T_ = '') <> 0  )"
	Endif
	
	cQuery := ChangeQuery(cQuery)		   

	If Select("TRBTMP") > 0
		dbSelectArea("TRBTMP")
		dbCloseArea()
	Endif
	
  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
  	TcSetField("TRBTMP","MOVIMENTO1","N",aTamVlr[1],aTamVlr[2])
  	TcSetField("TRBTMP","MOVIMENTO2","N",aTamVlr[1],aTamVlr[2])  	

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTVCompQryºAutor  ³Marcos S. Lobo      º Data ³  06/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem o saldo dos C.Custo x Item Contabil retornando um     º±±
±±º          ³alias TRBTMP executado com a query                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTVCompQry(dDataIni,dDataFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT7_DEBITO")
Local nVezes	    := 0
Local nStr			:= 1
Local nMes			:= 1
Local nColunas		:= 1

DEFAULT lMeses		:= .F.
DEFAULT lVlrZerado	:= .F.
DEFAULT lEntid		:= .F.

aAreaQry := GetArea()   

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
////////////////////////////////////////////////////////////


If lEntid     
	If cHeader == "CTD"  		
		cQuery := " SELECT CTD_ITEM ITEM, CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM, CTD_CLASSE TIPOITEM, CTD_ITSUP ITSUP, "					
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
		
		For nVezes := 1 to Len(aEntid)
			cQuery += "(SELECT SUM(CTV_CREDIT) - SUM(CTV_DEBITO) "
			cQuery += "	FROM "+ RetSqlName("CTV") + " CTV "
			cQuery += "	WHERE CTV_FILIAL =  '"+xFilial("CTV")+"' "
			cQuery += "	AND CTV_MOEDA = '"+cMoeda+"' "
			cQuery += "	AND CTV_TPSALD = '"+cSaldos+"' "
			cQuery += "	AND CTV_ITEM = ARQ.CTD_ITEM "
			cQuery += " AND CTV_CUSTO = '"+aEntid[nVezes]+"' " 
			cQuery += " AND CTV_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
			If lImpAntLP .and. dDataLP >= dDataINI
				cQuery += "	AND CTV_LP <> 'Z' "
			Endif
			cQuery += " AND CTV.D_E_L_E_T_ = '') COLUNA"+ALLTRIM(STR(nVezes))
			If nVezes <  Len(aEntid)
				cQuery += ","	
			Endif			
		Next     
		cQuery += " FROM "+RetSqlName("CTD") + " ARQ "
		cQuery += " WHERE ARQ.CTD_FILIAL = '"+xFilial("CTD")+"' "
		cQuery += "	AND ARQ.CTD_ITEM BETWEEN '" +cItemIni+"' AND '"+cItemFim+"' "
		cQuery += "	AND ARQ.CTD_CLASSE = '2' " 	
		
		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "	
		Endif		
		cQuery += "	AND ARQ.D_E_L_E_T_ = '' " 	

		If !lVlrZerado
			If Len(aEntid) > 0
				cQuery += " AND ( "
				For nVezes := 1 to Len(aEntid)
					cQuery += "(SELECT ROUND(SUM(CTV_CREDIT),2) - ROUND(SUM(CTV_DEBITO),2) "
					cQuery += "	FROM "+ RetSqlName("CTV") + " CTV "
					cQuery += "	WHERE CTV_FILIAL =  '"+xFilial("CTV")+"' "
				    
				 	cQuery += "	AND CTV_MOEDA = '"+cMoeda+"' "
					cQuery += "	AND CTV_TPSALD = '"+cSaldos+"' "
					cQuery += "	AND CTV_ITEM = ARQ.CTD_ITEM "
					cQuery += " AND CTV_CUSTO = '"+aEntid[nVezes]+"' " 
					cQuery += " AND CTV_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
					If lImpAntLP .and. dDataLP >= dDataINI
						cQuery += "	AND CTV_LP <> 'Z' "
					Endif
					cQuery += " AND CTV.D_E_L_E_T_ = '') <> 0 "
					If nVezes < Len(aEntid)
						cQuery += " OR "
					Endif
				Next
				cQuery += " ) "
			Endif
		Endif
	EndIf
Else
	If cHeader == "CTT"
		cQuery := " SELECT CTT_CUSTO CUSTO, CTD_ITEM ITEM, CTT_RES CCRES, CTT_DESC"+cMoeda+" DESCCC, CTT_CLASSE TIPOCC, CTT_CCSUP CCSUP, "	
		cQuery += " 	CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM, CTD_CLASSE TIPOITEM, CTD_ITSUP ITSUP, "
	
		If CtbExDtFim("CTD") 
			cQuery += " CTD_DTEXSF CTDDTEXSF, "
		EndIf
		
        
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY

		If lMeses .and. Len(aMeses) > 0     
			For nMes := 1 to Len(aMeses)
				cQuery += "  	(SELECT SUM(CTV_CREDIT) - SUM(CTV_DEBITO) "
				cQuery += " 		 	FROM "+RetSqlName("CTV")+" CTV "
				cQuery += "   			WHERE CTV_FILIAL = '"+xFilial("CTV")+"' "
				cQuery += "   			AND CTV_MOEDA = '"+cMoeda+"' "
				cQuery += "   			AND CTV_TPSALD = '"+cSaldos+"' "
				cQuery += "  			AND CTV_ITEM = ARQ2.CTD_ITEM "
				cQuery += "   			AND CTV_CUSTO = ARQ.CTT_CUSTO	 "
				cQuery += "    			AND CTV_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "
				If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
					cQuery += "	AND CTV_LP <> 'Z' "
				Endif
				cQuery += "   			AND CTV.D_E_L_E_T_ = '') COLUNA"+ALLTRIM(STR(nMes))
				If nMes < Len(aMeses)
						cQuery += ","	
				Endif
			Next
		Else
			cQuery += "  	(SELECT SUM(CTV_CREDIT) - SUM(CTV_DEBITO) "
			cQuery += " 		 	FROM "+RetSqlName("CTV")+" CTV "
			cQuery += "   			WHERE CTV_FILIAL = '"+xFilial("CTV")+"' "
			cQuery += "   			AND CTV_MOEDA = '"+cMoeda+"' "
			cQuery += "   			AND CTV_TPSALD = '"+cSaldos+"' "
			cQuery += "  			AND CTV_ITEM = ARQ2.CTD_ITEM "
			cQuery += "   			AND CTV_CUSTO = ARQ.CTT_CUSTO	 "
			cQuery += "    			AND CTV_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
			If lImpAntLP .and. dDataLP >= dDataINI
				cQuery += "	AND CTV_LP <> 'Z' "
			Endif	
			cQuery += "   			AND CTV.D_E_L_E_T_ = '') COLUNA1 "
		Endif

		cQuery += " FROM "+RetSqlName("CTT")+" ARQ, "+RetSqlName("CTD")+" ARQ2 "
		cQuery += " WHERE ARQ.CTT_FILIAL = '"+xFilial("CTT")+"'  	"
		cQuery += " AND ARQ.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
		cQuery += " AND ARQ.CTT_CLASSE = '2'  	"

		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' 	"
		Endif

		cQuery += " AND ARQ2.CTD_FILIAL = '"+xFilial("CTD")+"'  	"
		cQuery += " AND ARQ2.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"'  	"
		cQuery += " AND ARQ2.CTD_CLASSE = '2'  	"

		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ2.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "	
		Endif

		cQuery += " AND ARQ.D_E_L_E_T_ = ''  	"
		cQuery += " AND ARQ2.D_E_L_E_T_ = ''  	"

		If !lVlrZerado
			cQuery += " AND ( "
        
			If lMeses .and. Len(aMeses) > 0
				For nMes := 1 to Len(aMeses)
					cQuery += "  	(SELECT ROUND(SUM(CTV_CREDIT),2) - ROUND(SUM(CTV_DEBITO),2) "
					cQuery += " 		 	FROM "+RetSqlName("CTV")+" CTV "
					cQuery += "   			WHERE CTV_FILIAL = '"+xFilial("CTV")+"' "
					cQuery += "   			AND CTV_MOEDA = '"+cMoeda+"' "
					cQuery += "   			AND CTV_TPSALD = '"+cSaldos+"' "
					cQuery += "  			AND CTV_ITEM = ARQ2.CTD_ITEM "
					cQuery += "   			AND CTV_CUSTO = ARQ.CTT_CUSTO	 "
					cQuery += "    			AND CTV_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "					
					If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
						cQuery += "	AND CTV_LP <> 'Z' "
					Endif	
					cQuery += "   			AND CTV.D_E_L_E_T_ = '') <> 0 "
					If nMes < Len(aMeses)
						cQuery += " OR "
					Endif
				Next
			Else
				cQuery += "  	(SELECT SUM(CTV_CREDIT) - SUM(CTV_DEBITO) "
				cQuery += " 		 	FROM "+RetSqlName("CTV")+" CTV "
				cQuery += "   			WHERE CTV_FILIAL = '"+xFilial("CTV")+"' "
				cQuery += "   			AND CTV_MOEDA = '"+cMoeda+"' "
				cQuery += "   			AND CTV_TPSALD = '"+cSaldos+"' "
				cQuery += "  			AND CTV_ITEM = ARQ2.CTD_ITEM "
				cQuery += "   			AND CTV_CUSTO = ARQ.CTT_CUSTO "
				cQuery += "    			AND CTV_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
				If lImpAntLP .and. dDataLP >= dDataINI
					cQuery += "	AND CTV_LP <> 'Z' "
				Endif	
				cQuery += "   			AND CTV.D_E_L_E_T_ = '') <> 0 "
			Endif
			
			cQuery += " ) "
		Endif
	EndIf

EndIf

cQuery := ChangeQuery(cQuery)	

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif	

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
If lMeses
	For nColunas := 1 to Len(aMeses)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next 
ElseIf lEntid
	For nColunas := 1 to Len(aEntid)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next 
Else
	TcSetField("TRBTMP","COLUNA1","N",aTamVlr[1],aTamVlr[2])	
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTXCompQryºAutor  ³Marcos S. Lobo      º Data ³  06/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Alias TRBTMP com a composicao de Saldos Cl.Valor x  º±±
±±º          ³Item Contabil                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTXCompQry(dDataIni,dDataFim,cItemIni,cItemFim,cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT7_DEBITO")
Local nVezes	    := 0
Local nStr			:= 1
Local nMes 			:= 1		
Local nColunas		:= 1

DEFAULT lMeses		:= .F.
DEFAULT lVlrZerado	:= .F.
DEFAULT lEntid		:= .F.

aAreaQry := GetArea()   

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
////////////////////////////////////////////////////////////		

If lEntid     //Comparativo por 6 Entidades 
	If cHeader == "CTD"  		
		cQuery := " SELECT CTD_ITEM ITEM, CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM, CTD_CLASSE TIPOITEM, CTD_ITSUP ITSUP, "
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
	
		For nVezes := 1 to Len(aEntid)
			cQuery += "(SELECT SUM(CTX_CREDIT) - SUM(CTX_DEBITO) "
			cQuery += "	FROM "+ RetSqlName("CTX") + " CTX "
			cQuery += "	WHERE CTX_FILIAL =  '"+xFilial("CTX")+"' "
			cQuery += "	AND CTX_MOEDA = '"+cMoeda+"' "
			cQuery += "	AND CTX_TPSALD = '"+cSaldos+"' "
			cQuery += "	AND CTX_ITEM = ARQ.CTD_ITEM "
			cQuery += " AND CTX_CLVL = '"+aEntid[nVezes]+"' " 
			cQuery += " AND CTX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "	
			If lImpAntLP .and. dDataLP >= dDataINI
				cQuery += "	AND CTX_LP <> 'Z' "
			Endif	
			cQuery += " AND CTX.D_E_L_E_T_ = '') COLUNA"+ALLTRIM(STR(nVezes))
			If nVezes <  Len(aEntid)
				cQuery += ","	
			Endif			
		Next     
		cQuery += " FROM "+RetSqlName("CTD") + " ARQ "
		cQuery += " WHERE ARQ.CTD_FILIAL = '"+xFilial("CTD")+"' "
		cQuery += "	AND ARQ.CTD_ITEM BETWEEN '" +cItemIni+"' AND '"+cItemFim+"' "
		cQuery += "	AND ARQ.CTD_CLASSE = '2' " 	
		
		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "	
		Endif		
		cQuery += "	AND ARQ.D_E_L_E_T_ = '' " 	

		If !lVlrZerado
			If Len(aEntid) > 0
				cQuery += " AND ( "
				For nVezes := 1 to Len(aEntid)
					cQuery += "(SELECT ROUND(SUM(CTX_CREDIT),2) - ROUND(SUM(CTX_DEBITO),2) "
					cQuery += "	FROM "+ RetSqlName("CTX") + " CTX "
					cQuery += "	WHERE CTX_FILIAL =  '"+xFilial("CTX")+"' "
					cQuery += "	AND CTX_MOEDA = '"+cMoeda+"' "
					cQuery += "	AND CTX_TPSALD = '"+cSaldos+"' "
					cQuery += "	AND CTX_ITEM = ARQ.CTD_ITEM "
					cQuery += " AND CTX_CLVL = '"+aEntid[nVezes]+"' "
					cQuery += " AND CTX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
					If lImpAntLP .and. dDataLP >= dDataINI
						cQuery += "	AND CTX_LP <> 'Z' "
					Endif	
					cQuery += " AND CTX.D_E_L_E_T_ = '') <> 0 "
					If nVezes < Len(aEntid)
						cQuery += " OR "
					Endif
				Next
				cQuery += " ) "
			Endif
		Endif
	EndIf
Else
	cQuery := " SELECT CTH_CLVL CLVL, CTD_ITEM ITEM, CTH_RES CLVLRES, CTH_DESC"+cMoeda+" DESCCLVL, CTH_CLASSE TIPOCLVL, CTH_CLSUP CLSUP, "
	cQuery += " 	CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM, CTD_CLASSE TIPOITEM, CTD_ITSUP ITSUP, "
	cQuery += cCAMPUSU						/// ADICIONA OS CAMPOS DE USUARIO

	If lMeses .and. Len(aMeses) > 0     
		For nMes := 1 to Len(aMeses)
			cQuery += "  	(SELECT SUM(CTX_CREDIT) - SUM(CTX_DEBITO) "
			cQuery += " 		 	FROM "+RetSqlName("CTX")+" CTX "
			cQuery += "   			WHERE CTX_FILIAL = '"+xFilial("CTX")+"' "
			cQuery += "   			AND CTX_MOEDA = '"+cMoeda+"' "
			cQuery += "   			AND CTX_TPSALD = '"+cSaldos+"' "
			cQuery += "  			AND CTX_ITEM = ARQ2.CTD_ITEM "
			cQuery += "   			AND CTX_CLVL = ARQ.CTH_CLVL	 "
			cQuery += "    			AND CTX_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "
			If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
				cQuery += "	AND CTX_LP <> 'Z' "
			Endif	
			cQuery += "   			AND CTX.D_E_L_E_T_ = '') COLUNA"+ALLTRIM(STR(nMes))
			If nMes < Len(aMeses)
				cQuery += ","	
			Endif
		Next
	Else
		cQuery += "  	(SELECT SUM(CTX_CREDIT) - SUM(CTX_DEBITO) "
		cQuery += " 		 	FROM "+RetSqlName("CTX")+" CTX "
		cQuery += "   			WHERE CTX_FILIAL = '"+xFilial("CTX")+"' "
		cQuery += "   			AND CTX_MOEDA = '"+cMoeda+"' "
		cQuery += "   			AND CTX_TPSALD = '"+cSaldos+"' "
		cQuery += "  			AND CTX_ITEM = ARQ2.CTD_ITEM "
		cQuery += "   			AND CTX_CLVL = ARQ.CTH_CLVL	 "
		cQuery += "    			AND CTX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
		If lImpAntLP .and. dDataLP >= dDataINI
			cQuery += "	AND CTX_LP <> 'Z' "
		Endif	
		cQuery += "   			AND CTX.D_E_L_E_T_ = '') COLUNA1 "
	Endif

	cQuery += " FROM "+RetSqlName("CTH")+" ARQ, "+RetSqlName("CTD")+" ARQ2 "
	cQuery += " WHERE ARQ.CTH_FILIAL = '"+xFilial("CTH")+"'  	"
	cQuery += " AND ARQ.CTH_CLVL BETWEEN '"+cClvlIni+"' AND '"+cCLVlFim+"' "
	cQuery += " AND ARQ.CTH_CLASSE = '2'  	"

	If !Empty(aSetOfBook[1])
		cQuery += " AND ARQ.CTH_BOOK LIKE '%"+aSetOfBook[1]+"%' 	"
	Endif

	cQuery += " AND ARQ2.CTD_FILIAL = '"+xFilial("CTD")+"'  	"
	cQuery += " AND ARQ2.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"'  	"
	cQuery += " AND ARQ2.CTD_CLASSE = '2'  	"

	If !Empty(aSetOfBook[1])
		cQuery += " AND ARQ2.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "
	Endif

	cQuery += " AND ARQ.D_E_L_E_T_ = ''  	"
	cQuery += " AND ARQ2.D_E_L_E_T_ = ''  	"

	If !lVlrZerado
		cQuery += " AND ( "
        
		If lMeses .and. Len(aMeses) > 0
			For nMes := 1 to Len(aMeses)
				cQuery += "  	(SELECT ROUND(SUM(CTX_CREDIT),2) - ROUND(SUM(CTX_DEBITO),2) "
				cQuery += " 		 	FROM "+RetSqlName("CTX")+" CTX "
				cQuery += "   			WHERE CTX_FILIAL = '"+xFilial("CTX")+"' "
				cQuery += "   			AND CTX_MOEDA = '"+cMoeda+"' "
				cQuery += "   			AND CTX_TPSALD = '"+cSaldos+"' "
				cQuery += "  			AND CTX_ITEM = ARQ2.CTD_ITEM "
				cQuery += "   			AND CTX_CLVL = ARQ.CTH_CLVL	 "		
				cQuery += "    			AND CTX_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "
				If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
					cQuery += "	AND CTX_LP <> 'Z' "
				Endif	
				cQuery += "   			AND CTX.D_E_L_E_T_ = '') <> 0 "
				If nMes < Len(aMeses)
					cQuery += " OR "
				Endif            
			Next
		Else
			cQuery += "  	(SELECT SUM(CTX_CREDIT) - SUM(CTX_DEBITO) "
			cQuery += " 		 	FROM "+RetSqlName("CTX")+" CTX "
			cQuery += "   			WHERE CTX_FILIAL = '"+xFilial("CTX")+"' "
			cQuery += "   			AND CTX_MOEDA = '"+cMoeda+"' "
			cQuery += "   			AND CTX_TPSALD = '"+cSaldos+"' "
			cQuery += "  			AND CTX_ITEM = ARQ2.CTD_ITEM "
			cQuery += "   			AND CTX_CLVL = ARQ.CTH_CLVL	 "
			cQuery += "    			AND CTX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
			If lImpAntLP .and. dDataLP >= dDataINI
				cQuery += "	AND CTX_LP <> 'Z' "
			Endif	
			cQuery += "   			AND CTX.D_E_L_E_T_ = '') <> 0 "
		Endif
		cQuery += " ) "		
	Endif

EndIf

cQuery := ChangeQuery(cQuery)	

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif	

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
If lEntid
	For nColunas := 1 to Len(aEntid)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next 	
Else
	If lMeses
		For nColunas := 1 to Len(aMeses)
			TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
		Next
	Else
		TcSetField("TRBTMP","COLUNA1","N",aTamVlr[1],aTamVlr[2])	
	EndIf
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTUCmpQry ºAutor  ³Marcos S. Lobo      º Data ³  06/16/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos por Entid. º±±
±±º          ³C.Custo, Item ou CL.Valor                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTUCmpQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,;
					cMoeda,cTpSld1,cTpSld2,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
					cSegAte,lVariacao0,nDivide,nGrupo,bVariacao,cIdent,lCt1Sint,cString,cFILUSU)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT7_DEBITO")
Local nStr			:= 1

DEFAULT lVariacao0	:= .F.

DO CASE
CASE cIdent == "CTD"
	cFieldQry	:= " CTD_ITEM ITEM	,CTD_RES ITEMRES, CTD_DESC"+cMoeda+" DESCITEM	, CTD_CLASSE TIPOITEM	, CTD_ITSUP ITSUP, "
	cOrdQry		:= "CTD_ITEM"
	cEntIni		:= cITEMIni
	cEntFim		:= cITEMFim
CASE cIdent == "CTT"
	cFieldQry	:= " CTT_CUSTO CUSTO	,CTT_RES CCRES	, CTT_DESC"+cMoeda+" DESCCC		, CTT_CLASSE TIPOCC		, CTT_CCSUP CCSUP, "
	cOrdQry		:= "CTT_CUSTO"
	cEntIni		:= cCCIni
	cEntFim		:= cCCFim
CASE cIdent == "CTH"
	cFieldQry	:= " CTH_CLVL CLVL	,CTH_RES CLVLRES, CTH_DESC"+cMoeda+" DESCCLVL	, CTH_CLASSE TIPOCLVL	, CTH_CLSUP CLSUP, "
	cOrdQry		:= "CTH_CLVL"
	cEntIni		:= cCLVLIni
	cEntFim		:= cCLVLFim
ENDCASE

aAreaQry := GetArea()

cQuery := " SELECT "+cFieldQry
	
	////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////
	
	cQuery += " 	(SELECT SUM(CTU_CREDIT) - SUM(CTU_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	cQuery += " 			WHERE CTU_FILIAL = '"+xFilial("CTU")+"'  "
	cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSld1+"' "
	cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
	cQuery += " 			AND CTU_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') MOVIMENTO1, "
	cQuery += " 		(SELECT SUM(CTU_CREDIT) - SUM(CTU_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
	cQuery += " 			WHERE CTU_FILIAL = '"+xFilial("CTU")+"'  "
	cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
	cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTU_TPSALD = '"+cTpSld2+"' "
	cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
	cQuery += " 			AND CTU_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuery += " 			AND CTU.D_E_L_E_T_ = '') MOVIMENTO2 "
	cQuery += " 	FROM "+RetSqlName(cIdent)+" ARQ	" 
	cQuery += " 	WHERE ARQ."+cIdent+"_FILIAL = '"+xFilial(cIdent)+"' "
	cQuery += " 	AND ARQ."+cOrdQry+" BETWEEN '"+cEntIni+"' AND '"+cEntFim+"' "
	cQuery += " 	AND ARQ."+cIdent+"_CLASSE = '2' "
	
	If !Empty(aSetOfBook[1])										//// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
		cQuery += " 	AND ARQ."+cIdent+"_BOOK LIKE '%"+aSetOfBook[1]+"%' "    //// FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
	Endif
	cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
     
	If !lVariacao0
		cQuery += " 	AND ( "
		cQuery += " 	(SELECT SUM(CTU_CREDIT) - SUM(CTU_DEBITO) "
		cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
		cQuery += " 			WHERE CTU_FILIAL = '"+xFilial("CTU")+"'  "
		cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
		cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CTU_TPSALD = '"+cTpSld1+"' "
		cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
		cQuery += " 			AND CTU_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
		cQuery += " 			AND CTU.D_E_L_E_T_ = '') <> 0 "
		cQuery += " OR "
		cQuery += " 		(SELECT SUM(CTU_CREDIT) - SUM(CTU_DEBITO) "
		cQuery += "			 	FROM "+RetSqlName("CTU")+" CTU "
		cQuery += " 			WHERE CTU_FILIAL = '"+xFilial("CTU")+"'  "
		cQuery += "				AND '"+cIdent+"' = CTU_IDENT "
		cQuery += " 			AND CTU_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CTU_TPSALD = '"+cTpSld2+"' "
		cQuery += " 			AND ARQ."+cOrdQry+"	= CTU_CODIGO "
		cQuery += " 			AND CTU_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
		cQuery += " 			AND CTU.D_E_L_E_T_ = '') <> 0 )"
	Endif
           
	cQuery := ChangeQuery(cQuery)		   

	If Select("TRBTMP") > 0
		dbSelectArea("TRBTMP")
		dbCloseArea()
	Endif
	
  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
  	TcSetField("TRBTMP","MOVIMENTO1","N",aTamVlr[1],aTamVlr[2])
  	TcSetField("TRBTMP","MOVIMENTO2","N",aTamVlr[1],aTamVlr[2])

	If TRBTMP->( FieldPos(cIdent+"DTEXSF") ) > 0
		Do Case
		Case cIdent == "CTT"     
			If CtbExDtFim("CTT") 
			  	TcSetField("TRBTMP","CTTDTEXSF","D",8,0)	
			EndIf
		Case cIdent == "CTD"
			If CtbExDtFim("CTD") 
			  	TcSetField("TRBTMP","CTDDTEXSF","D",8,0)	
			EndIf
		Case cIdent == "CTH"
			If CtbExDtFim("CTH") 
			  	TcSetField("TRBTMP","CTHDTEXSF","D",8,0)	
			EndIf
		EndCase
   EndIf
	
RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT3CompQryºAutor  ³Simone Mie Sato     º Data ³  30/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem o saldo dos C.Custo x Conta retornando um alias       º±±
±±º          ³TRBTMP executado com a query                          	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT3CompQry(dDataIni,dDataFim,cCCIni,cCCFim,cContaIni,cContaFim,cMoeda,cSaldos,aSetOfBook,lImpAntLP,;
							dDataLP,lMeses,aMeses,lVlrZerado,lEntid,aEntid,cHeader,cString,cFILUSU,lAcum)

Local cQuery		:= ""
Local aAreaQry		:= {}		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT7_DEBITO")
Local nStr			:= 0
Local nMes			:= 0
Local nColunas		:= 0

DEFAULT lMeses		:= .F.
DEFAULT lVlrZerado:= .F.
DEFAULT lEntid		:= .F.
DEFAULT lAcum		:= .F.

aAreaQry := GetArea()   

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
////////////////////////////////////////////////////////////

If lMeses
	If cHeader == "CTT"
		cQuery := " SELECT CTT_CUSTO CUSTO, CT1_CONTA CONTA, CTT_RES CCRES, CTT_DESC"+cMoeda+" DESCCC, CTT_CLASSE TIPOCC, CTT_CCSUP CCSUP, "
		cQuery += " 	CT1_RES CTARES, CT1_DESC"+cMoeda+" DESCCTA, CT1_CLASSE TIPOCONTA, CT1_CTASUP CTASUP, CT1_GRUPO GRUPO, "
		cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY

		If lMeses .and. Len(aMeses) > 0     
			For nMes := 1 to Len(aMeses)
				cQuery += "  	(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) "
				cQuery += " 		 	FROM "+RetSqlName("CT3")+" CT3 "
				cQuery += "   			WHERE CT3_FILIAL = '"+xFilial("CT3")+"' "
				cQuery += "   			AND CT3_MOEDA = '"+cMoeda+"' "
				cQuery += "   			AND CT3_TPSALD = '"+cSaldos+"' "
				cQuery += "   			AND CT3_CUSTO = ARQ.CTT_CUSTO "
				cQuery += "  			AND CT3_CONTA = ARQ2.CT1_CONTA "
				If lAcum 
					cQuery += " 		AND CT3_DATA <= '"+DTOS(aMeses[nMes,3])+"' "
				Else
					cQuery += "    	AND CT3_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "
				EndIf
				If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
					cQuery += "	AND CT3_LP <> 'Z' "
				Endif
				cQuery += "   			AND CT3.D_E_L_E_T_ = '') COLUNA"+ALLTRIM(STR(nMes))
				If nMes < Len(aMeses)
						cQuery += ","	
				Endif
			Next
		Else
			cQuery += "  	(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) "
			cQuery += " 		 	FROM "+RetSqlName("CT3")+" CT3 "
			cQuery += "   			WHERE CT3_FILIAL = '"+xFilial("CT3")+"' "
			cQuery += "   			AND CT3_MOEDA = '"+cMoeda+"' "
			cQuery += "   			AND CT3_TPSALD = '"+cSaldos+"' "
			cQuery += "   			AND CT3_CUSTO = ARQ.CTT_CUSTO	 "
			cQuery += "  			AND CT3_CONTA = ARQ2.CT1_CONTA "
			If lAcum 
				cQuery += " 		AND CT3_DATA <= '"+DTOS(dDataFim)+"' "
			Else
				cQuery += "			AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
			EndIf
			If lImpAntLP .and. dDataLP >= dDataINI
				cQuery += "	AND CT3_LP <> 'Z' "
			Endif	
			cQuery += "   			AND CT3.D_E_L_E_T_ = '') COLUNA1 "
		Endif

		cQuery += " FROM "+RetSqlName("CTT")+" ARQ, "+RetSqlName("CT1")+" ARQ2 "
		cQuery += " WHERE ARQ.CTT_FILIAL = '"+xFilial("CTT")+"'  	"
		cQuery += " AND ARQ.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
		cQuery += " AND ARQ.CTT_CLASSE = '2'  	"

		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' 	"
		Endif

		cQuery += " AND ARQ2.CT1_FILIAL = '"+xFilial("CT1")+"'  	"
		cQuery += " AND ARQ2.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"'  	"
		cQuery += " AND ARQ2.CT1_CLASSE = '2'  	"

		If !Empty(aSetOfBook[1])
			cQuery += " AND ARQ2.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "	
		Endif

		cQuery += " AND ARQ.D_E_L_E_T_ = ''  	"
		cQuery += " AND ARQ2.D_E_L_E_T_ = ''  	"

		If !lVlrZerado
			cQuery += " AND ( "
        
			If lMeses .and. Len(aMeses) > 0
				For nMes := 1 to Len(aMeses)
					cQuery += "  	(SELECT ROUND(SUM(CT3_CREDIT),2) - ROUND(SUM(CT3_DEBITO),2) "
					cQuery += " 		 	FROM "+RetSqlName("CT3")+" CT3 "
					cQuery += "   			WHERE CT3_FILIAL = '"+xFilial("CT3")+"' "
					cQuery += "   			AND CT3_MOEDA = '"+cMoeda+"' "
					cQuery += "   			AND CT3_TPSALD = '"+cSaldos+"' "
					cQuery += "   			AND CT3_CUSTO = ARQ.CTT_CUSTO	 "
					cQuery += "  			AND CT3_CONTA = ARQ2.CT1_CONTA "
					If lAcum 
						cQuery += " 		AND CT3_DATA <= '"+DTOS(aMeses[nMes,3])+"' "
					Else
						cQuery += "    	AND CT3_DATA BETWEEN '"+DTOS(aMeses[nMes,2])+"' AND '"+DTOS(aMeses[nMes,3])+"' "					
					EndIf
					If lImpAntLP .and. dDataLP >= aMeses[nMes,2]
						cQuery += "	AND CT3_LP <> 'Z' "
					Endif	
					cQuery += "   			AND CT3.D_E_L_E_T_ = '') <> 0 "
					If nMes < Len(aMeses)
						cQuery += " OR "
					Endif
				Next
			Else
				cQuery += "  	(SELECT SUM(CT3_CREDIT) - SUM(CT3_DEBITO) "
				cQuery += " 		 	FROM "+RetSqlName("CT3")+" CT3 "
				cQuery += "   			WHERE CT3_FILIAL = '"+xFilial("CT3")+"' "
				cQuery += "   			AND CT3_MOEDA = '"+cMoeda+"' "
				cQuery += "   			AND CT3_TPSALD = '"+cSaldos+"' "
				cQuery += "   			AND CT3_CUSTO = ARQ.CTT_CUSTO "
				cQuery += "  			AND CT3_CONTA = ARQ2.CT1_CONTA "
				If lAcum 
					cQuery += " 		AND CT3_DATA <= '"+DTOS(dDataFim)+"' "
				Else
					cQuery += "			AND CT3_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
				EndIf
				If lImpAntLP .and. dDataLP >= dDataINI
					cQuery += "	AND CT3_LP <> 'Z' "
				Endif	
				cQuery += "   			AND CT3.D_E_L_E_T_ = '') <> 0 "
			Endif
			
			cQuery += " ) "
		Endif
	EndIf

EndIf

cQuery := ChangeQuery(cQuery)	

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif	

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
If lMeses
	For nColunas := 1 to Len(aMeses)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next 
ElseIf lEntid
	For nColunas := 1 to Len(aEntid)
		TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
	Next 
Else
	TcSetField("TRBTMP","COLUNA1","N",aTamVlr[1],aTamVlr[2])	
EndIf

RestArea(aAreaQry)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SupCompMes³ Autor ³ Simone Mie Sato       ³ Data ³ 24.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Comparativo do CT3.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpO2 = Objeto oText                                       ³±±
±±³          ³ ExpO3 = Objeto oDlg                                        ³±±
±±³          ³ ExpL1 = lEnd                                               ³±±
±±³          ³ ExpD1 = Data Inicial                                       ³±±
±±³          ³ ExpD2 = Data Final                                         ³±±
±±³          ³ ExpC1 = Conta Inicial                                      ³±±
±±³          ³ ExpC2 = Conta Final                                        ³±±
±±³          ³ ExpC3 = Classe de Valor Inicial                            ³±±
±±³          ³ ExpC4 = Classe de Valor Final                              ³±±
±±³          ³ ExpC5 = Moeda		                                      ³±±
±±³          ³ ExpC6 = Saldo	                                          ³±±
±±³          ³ ExpA1 = Set Of Book	                                      ³±±
±±³          ³ ExpN1 = Tamanho da descricao da conta	                  ³±±
±±³          ³ ExpC7 = Ate qual segmento sera impresso (nivel)			  ³±±
±±³          ³ ExpC8 = Filtra por Segmento		                          ³±±
±±³          ³ ExpC9 = Segmento Inicial		                              ³±±
±±³          ³ ExpC10= Segmento Final  		                              ³±±
±±³          ³ ExpC11= Segmento Contido em  	                          ³±±
±±³          ³ ExpL12= Se imprime total acumulado	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                      
Function SupCompMes(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
				cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				lNImpMov,cAlias,lCusto,lItem,lClvl,lAtSldBase,lAtSldCmp,nInicio,nFinal,cFilDe,;
				cFilAte,lImpAntLP,dDataLP,nDivide,cTpVlr,lFiliais,aFiliais,lMeses,aMeses,lVlrZerado,lEntid,aEntid)
				         
Local aSaveArea 	:= GetArea()
Local cMascara1 	:= ""
Local cMascara2		:= ""
Local nPos			:= 0
Local nDigitos		:= 0
Local cEntid1		:= ""	//Codigo da Entidade Principal
Local cEntid2   	:= "" 	//Codigo da Entidade do Corpo do Relatorio              
local nSaldoAnt 	:= 0
Local nSaldoDeb 	:= 0
Local nSaldoCrd 	:= 0
Local nSaldoAtu 	:= 0
Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0
Local nRegTmp   	:= 0
Local nOrder		:= 0
Local cChave		:= ""
Local bCond1		:= {||.F.}
Local bCond2		:= {||.F.}
Local cCadAlias1	:= ""	//Alias do Cadastro da Entidade Principal
Local cCadAlias2	:= ""	//Alias do Cadastro da Entidade que sera impressa no corpo.
Local cCodEnt1		:= ""	//Codigo da Entidade Principal
Local cCodEnt2		:= ""	//Codigo da Entidade que sera impressa no corpo do relat.
Local cDesc1		:= ""
Local cDesc2		:= ""
Local cDescEnt		:= ""
Local cDescEnt1		:= ""	//Descricao da Entidade Principal                           
Local cDescEnt2		:= ""	//Descricao da Entidade que sera impressa no corpo.                          
Local cCodSup1		:= ""	//Cod.Superior da Entidade Principal
Local cCodSup2		:= ""	//Cod.Superior da Entidade que sera impressa no corpo.
Local nRecno1		:= ""
Local nRecno2		:= ""
Local cEntidSup		:= ""
Local nTamDesc1		:= ""
Local nTamDesc2		:= ""
Local cOrigem		:= ""
Local cIndice		:= ""
Local cMensagem		:= OemToAnsi(STR0016)+ OemToAnsi(STR0017)
Local dMinData	                                      
Local nTotVezes		:= 0
Local aMovimento	:= {0,0,0,0,0,0}
Local nMeter		:= 0
Local nVezes		:= 1 

DEFAULT lEntid 		:= .F.
DEFAULT aEntid		:= {}

lFiliais			:= Iif(lFiliais == Nil,.F.,lFiliais)
aFiliais			:= Iif(aFiliais==Nil,{},aFiliais)	
lMeses				:= Iif(lMeses == NIl, .F.,lMeses)
aMeses				:= Iif(aMeses==Nil,{},aMeses)
nDivide 			:= Iif(nDivide == Nil,1,nDivide)
lVlrZerado			:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)

If lFiliais	//Se for Comparativo por Filiais
	nTotVezes := Len(aFiliais)		
Else
	If lMeses	//Se for Comparativo por Mes
		nTotVezes := Len(aMeses)
	Else 
		If lEntid	//// se for comparativo x 6 entidades (em parâmetro)
			nTotVezes := Len(aEntid)
		Endif
	EndIf
Endif

Do Case                  
Case cAlias == 'CT3'
	If cHeader == 'CTT'
	//nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CT1'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'CONTA'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'CTASUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[5]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CT1_DESC"+cMoeda))		
		cDescEnt1	:= "DESCCC"		
		cSuperior	:= 'CTT_FILIAL+CTT_CCSUP'
	EndIf
Case cAlias == 'CTV'     
	cOrigem		:= 'CT4'	
	If cHeader == 'CTT'		//Se for C.Custo/Item
		nOrder 		:= 2
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO' 
		cCodEnt2	:=	'ITEM'
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'		
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item
		nTamDesc1	:=	Len(CriaVar("CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD_DESC"+cMoeda))		
		cDescEnt1	:= "DESCCC"
		cSuperior	:= 'CTT_FILIAL+CTT_CCSUP'		
	ElseIf cHeader == 'CTD' 	//Se for Item/C.Custo                              	
		nOrder 		:= 1	
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'ITEM' 
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'ITSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item	
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT_DESC"+cMoeda))	
		cDescEnt1	:= "DESCITEM"              
		cSuperior	:= 'CTD_FILIAL+CTD_ITSUP'		
	EndIf	
Case cAlias == 'CTW'	
	cOrigem		:= 'CTI'	
	If cHeader == 'CTH'//Se for Cl.Valor/C.Custo
		nOrder 		:= 1      
		cCadAlias1	:= 'CTH'	
		cCadAlias2	:= 'CTT'
		cCodEnt1	:= 'CLVL'  
		cCodEnt2	:= 'CUSTO'
		cCodSup1	:= 'CLSUP'
		cCodSup2	:= 'CCSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Classe de Valor
		cMascara2	:= aSetOfBook[6]	//Mascara do Centro de Custo
		nTamDesc1	:=	Len(CriaVar("CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTT_DESC"+cMoeda))				
		cDescEnt1	:= "DESCCLVL"		
		cSuperior	:= 'CTH_FILIAL+CTH_CLSUP'				
	ElseIf cHeader == 'CTT'//Se for C.Custo/Cl.Valor
		nOrder 		:= 2      
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTH'			
		cCodEnt1	:= 'CUSTO'  
		cCodEnt2	:= 'CLVL'
		cCodSup1  	:= 'CCSUP'
		cCodSup2	:= 'CLSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[8]	//Mascara da Classe de Valor	
		nTamDesc1	:=	Len(CriaVar("CTT_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH_DESC"+cMoeda))		
		cDescEnt1	:= "DESCCC"		
		cSuperior	:= 'CTT_FILIAL+CTT_CCSUP'		
	EndIf
Case cAlias == 'CTX'   
	cOrigem		:= 'CTI'	 
	If cHeader == 'CTH'//Se for Cl.Valor/Item
		nOrder 		:= 2      
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD_DESC"+cMoeda))				
		cDescEnt1	:= "DESCCLVL"		
		cSuperior	:= 'CTH_FILIAL+CTH_CLSUP'				
	ElseIf cHeader == 'CTD'//Se for Item/Cl.Valor
		nOrder		:= 1
		cCadAlias1	:= 'CTD'
		cCadAlias2	:= 'CTH'
		cCodEnt1	:=	'ITEM'
		cCodEnt2	:=	'CLVL'
		cCodSup1  	:=	'ITSUP'
		cCodSup2	:=	'CLSUP'
		cMascara1	:= aSetOfBook[7]	//Mascara do Item Contab.
		cMascara2	:= aSetOfBook[8]	//Mascara da Cl.Valor
		nTamDesc1	:=	Len(CriaVar("CTD_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTH_DESC"+cMoeda))				
		cDescEnt1	:= "DESCITEM"		
		cSuperior	:= 'CTD_FILIAL+CTD_ITSUP'				
	EndIf

Case cAlias == 'CTD'     //// CASO SEJA INVERTIDO O cHeader x cAlias
	cOrigem		:= 'CT4'	

	If cHeader == 'CTV'		//Se for C.Custo/Item
		cInd	:= "ITEM+CUSTO"
		cCadAlias1	:= 'CTT'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CUSTO'
		cCodEnt2	:= 'ITEM' 
		cCodSup1	:= 'CCSUP'
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[6]	//Mascara do Centro de Custo
		cMascara2	:= aSetOfBook[7]	//Mascara do Item	
		nTamDesc1	:= Len(CriaVar("CTT_DESC"+cMoeda))	
		nTamDesc2	:= Len(CriaVar("CTD_DESC"+cMoeda))
		cDescEnt1	:= "DESCCC"
		cSuperior	:= 'CTT_FILIAL+CTT_CCSUP'						
	ElseIf cHeader == 'CTX' 	//Se for Item x Classe de Valor                              	
		cInd	:= "ITEM+CLVL"
		cCadAlias1	:= 'CTH'
		cCadAlias2	:= 'CTD'
		cCodEnt1	:= 'CLVL'
		cCodEnt2	:= 'ITEM'
		cCodSup1	:= 'CLSUP'      
		cCodSup2	:= 'ITSUP'
		cMascara1	:= aSetOfBook[8]	//Mascara da Cl.Valor
		cMascara2	:= aSetOfBook[7]	//Mascara do Item Contab.
		nTamDesc1	:=	Len(CriaVar("CTH_DESC"+cMoeda))
		nTamDesc2	:=	Len(CriaVar("CTD_DESC"+cMoeda))				
		cDescEnt1	:= "DESCCLVL"		
		cSuperior	:= 'CTH_FILIAL+CTH_CLSUP'								
	EndIf


EndCase

cChave 		:= xFilial(cAlias)+cMoeda+cSaldos+cEntidIni1+cEntidIni2+dtos(dDataIni)
bCond1		:= {||&(cCadAlias1+"->"+cCadAlias1+"_FILIAL") == xFilial(cCadAlias1) .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) >= cEntidIni1 .And. &(cCadAlias1+"->"+cCadAlias1+"_"+cCodEnt1) <= cEntidFim1 }
bCond2		:= {||&(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial(cCadAlias2) .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) >= cEntidIni2 .And. &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2) <= cEntidFim2 }


DbSelectArea(cCadAlias1)

If !Empty(cSuperior) .And. Empty(IndexKey(5))
	IndRegua(cCadAlias1, cIndice := (CriaTrab(, .F. )), cSuperior,,, STR0001)
	nIndex:=RetIndex(cCadAlias1)+1
	dbSelectArea(cCadAlias1)
	#IfNDef TOP
		dbSetIndex(cIndice+OrdBagExt())	
	#Endif
Else
	nIndex := 5
Endif


// Grava sinteticas
dbSelectArea("cArqTmp")	
If ValType(oMeter) == "O"
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIF
dbGoTop()  

While!Eof()                                                                         
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"
	   		oMeter:Set(nMeter)
	  	EndIf
  	EndIf

	nRegTmp := Recno()      
	aMovimento	:= {}
	For nVezes	:= 1 to nTotVezes
		Aadd(aMovimento, 0)               				
	Next
	
	For nVezes := 1 to nTotVezes
		aMovimento[nVezes] := &("COLUNA"+Alltrim(Str(nVezes,2)))	     
	Next
	
	If cAlias == 'CT3' 
		cEntid 	 := &("cArqTmp->"+cCodEnt1)
		cDescEnt := &("cArqTmp->"+cDescEnt1)
	EndIf                           
	
	dbSelectArea(cCadAlias1)
	cEntidG	:= cEntid	
	dbSetOrder(1)
	MsSeek(xFilial(cCadAlias1)+cEntidG)
	
	While !Eof() .And. &(cCadAlias1 + "->" + cCadAlias1 + "_FILIAL") == xFilial()
	
        nReg := cArqTmp->(Recno())
	
		dbSelectArea(cCadAlias2)
		dbSetOrder(1)      
		
		cEntidSup := &("cArqTmp->"+cCodEnt2)

		MsSeek(xFilial(cCadAlias2)+ cEntidSup) 		
		
		If cEntid = cEntidG
			cEntidSup := &("cArqTmp->"+cCodSup2)
			MsSeek(xFilial(cCadAlias2)+ cEntidSup)
		Endif
		
		cDesc1	 := &((cCadAlias1)+ "->"+cCadAlias1+"_DESC"+cMoeda)		
		
		If Empty(cDesc1) 
			cDesc1	 := &((cCadAlias1)+ "->"+cCadAlias1+"_DESC01")				
		EndIf
		
		While !Eof() .And. &(cCadAlias2+"->"+cCadAlias2+"_FILIAL") == xFilial()

			cEntid1	 := &("cArqTmp->"+cCodEnt1)
//			cDesc1	 := &("cArqTmp->"+cDescEnt1)
			cEntSup2 := &(cCadAlias2+"->"+cCadAlias2+"_"+cCodEnt2)
								
			cDescEnt2	:= (cCadAlias2+"->"+cCadAlias2+"_DESC")
			cDesc2		:= &(cDescEnt2+cMoeda)			        
			If Empty(cDesc2)	// Caso nao preencher descricao da moeda selecionada		
				cDesc2	:= &(cDescEnt2+"01")
			Endif

			If lEntid									/// SE FOR ENTIDADE X 6 CODIGOS DE ENTIDADE
				cSeek 		:= cEntSup2//cEntid1		/// PROCURA SOMENTE A ENTIDADE SUPERIOR POIS PODE NÃO ESTAR AMARRADO A 1ª ENTIDADE
			Else
				cSeek 		:= cEntidG+cEntidSup
			Endif
			dbSelectArea("cArqTmp")
			dbSetOrder(1)      
			If !MsSeek(cSeek)
				RecLock("cArqTmp",.T.)			
				Do Case               
				Case cAlias == 'CT3'
					If cHeader == 'CTT'
						Replace CUSTO		With cEntidG
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace CONTA		With cEntidSup
						Replace DESCCTA 	With cDesc2
						Replace TIPOCONTA	With CT1->CT1_CLASSE
						Replace CTASUP 		With CT1->CT1_CTASUP	
						Replace CTARES 		With CT1->CT1_RES				
						Replace GRUPO 		With CT1->CT1_GRUPO
					EndIf
				Case cAlias == 'CTV'      
					If cHeader	== 'CTT'	//Se for Centro de Custo/Item
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace ITEM 		With cEntSup2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES			
					ElseIf cHeader == 'CTD'	//Se for Item/C.Custo
						Replace ITEM 		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CUSTO   	With cEntSup2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
					EndIf			
				Case cAlias == 'CTW'
					If cHeader	== 'CTH'		//Se for Cl.Valor/C.Custo
						Replace CLVL    	With cEntid1
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace CUSTO   	With cEntSup2
						Replace DESCCC		With cDesc2
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
					ElseIf cHeader	== 'CTT'	//Se for C.Custo/Cl.Valor
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES				                        	
						Replace CLVL    	With cEntSup2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					EndIf
				Case cAlias == 'CTX'                   
					If cHeader == 'CTH'	//Se for Cl.Valor/Item
						Replace CLVL    	With cEntid1 
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace ITEM		With cEntSup2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
					ElseIf cHeader	== 'CTD'	//Se for Item/Cl.Valor
						Replace ITEM		With cEntid1
						Replace DESCITEM	With cDesc1
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
						Replace CLVL    	With cEntSup2
						Replace DESCCLVL	With cDesc2
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES			
					Endif
				
				Case cAlias == 'CTD'		/// Se for cHeader x cAlias invertido
					If cHeader	== 'CTV'		//Se for Item x C.Custo
						Replace CUSTO   	With cEntid1
						Replace DESCCC		With cDesc1
						Replace TIPOCC 		With CTT->CTT_CLASSE			
						Replace CCSUP 		With CTT->CTT_CCSUP	
						Replace CCRES		With CTT->CTT_RES	
						Replace ITEM 		With cEntSup2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES			
					ElseIf cHeader	== 'CTX'	//Se for ITEM X Cl.Valor
						Replace CLVL    	With cEntid1 
						Replace DESCCLVL	With cDesc1
						Replace TIPOCLVL 	With CTH->CTH_CLASSE
						Replace CLSUP    	With CTH->CTH_CLSUP
						Replace CLVLRES		With CTH->CTH_RES
						Replace ITEM		With cEntSup2
						Replace DESCITEM	With cDesc2
						Replace TIPOITEM 	With CTD->CTD_CLASSE
						Replace ITSUP  		With CTD->CTD_ITSUP		
						Replace ITEMRES		With CTD->CTD_RES					
					EndIf
				EndCase
			Else
				RecLock("cArqTmp",.F.)
			EndIf    
		
			For nVezes := 1 to nTotVezes
				If cTpVlr == 'M'
					Replace &("COLUNA"+	Alltrim(Str(nVezes,2))) With (&("COLUNA"+Alltrim(Str(nVezes,2)))+aMovimento[nVezes])
				EndIf
    		Next
		
			dbSelectArea(cCadAlias2)
			cEntidSup	:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2)
			If Empty(&(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2)) //.And. Empty(&(cCadAlias1+"->"+cCadAlias1+"_"+cCodSup1))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cCadAlias2)
				Exit                     						
			EndIf		
	
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea(cCadAlias2)
			cEntidSup	:= &(cCadAlias2+"->"+cCadAlias2+"_"+cCodSup2)			
			If Empty(cEntidSup) .And. Empty(&(cCadAlias1+ "->"+cCadAlias1+"_" + cCodSup1))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea(cCadAlias2)
			EndIf		
			
			MsSeek(xFilial(cCadAlias2)+ cEntidSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nReg)
		dbSelectArea(cCadAlias1)
		cEntidG	:= &(cCadAlias1+ "->"+cCadAlias1+"_"  + cCodSup1)
		If Empty(cEntidG)		// Ultimo Nivel gerencial
			Exit                                         	
		EndIf
		MsSeek(xFilial(cCadAlias1)+cEntidG)
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nREgTmp)
	dbSkip()
EndDo              

If ! Empty(cIndice)
	dbSelectArea(cCadAlias1)
	dbClearFil()
	RetIndex(cCadalias1)
	dbSetOrder(1)
   	Ferase(cIndice + OrdBagExt()) 
Endif

RestArea(aSaveArea)

Return				
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT4Bln3EntºAutor  ³Simone Mie Sato     º Data ³  11/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos CC x Conta º±±
±±º          ³x Item.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT4Bln3Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,;
					cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)	

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT4_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU
Local nStruLen
Local nStr
Local lCT1EXDTFIM := CtbExDtFim("CT1") 
Local cQryFil	:= ""
Local cTmpCT4Fil
                             
DEFAULT cFilUsu	:= ""
DEFAULT aSelFil	:= {}
DEFAULT lTodasFil := .F.
DEFAULT aTmpFil	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CT4_FILIAL " + GetRngFil( aSelFil, "CT4", .T., @cTmpCT4Fil )
	aAdd(aTmpFil, cTmpCT4Fil)
Endif
                   
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
////////////////////////////////////////////////////////////				


If TCGetDb() == "POSTGRES"		
	cQuery := " SELECT CHAR(3) 'CT3' ALIAS,  ' ' ITEM, CTT_CUSTO CUSTO, CT1_CONTA CONTA, "
Else
	cQuery := " SELECT 'CT3' ALIAS,  ' ' ITEM, CTT_CUSTO CUSTO, CT1_CONTA CONTA, "
EndIf

cQuery += "   	CT1.CT1_NORMAL NORMAL, CT1.CT1_RES CTARES, CT1.CT1_CTASUP SUPERIOR, CT1.CT1_CLASSE TIPOCONTA, "
cQuery += "   	CTT.CTT_RES CCRES, CTT.CTT_CCSUP CCSUP,  CTT.CTT_CLASSE TIPOCC, "
cQuery += "   	' ' ITEMRES, ' ' TIPOITEM, "

If lCT1EXDTFIM
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " ' ' CTDDTEXSF, "
EndIf
If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC, ' ' DESCITEM, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, CTT_DESC01 DESCCC01, ' ' DESCITEM, ' ' DESCIT01, "
EndIf

cQuery += cCampUSU									//// ADICIONA OS CAMPOS DO FILTRO DE USUARIO NA QUERY

/////////////////////////////////////////////////////////////////////////
/////////////////////// FILTRA AS CONTAS PAI ////////////////////////////
/////////////////////////////////////////////////////////////////////////

If TCGetDb() == "POSTGRES"		
	cQuery := " SELECT CHAR(3) 'CT3' ALIAS,  ' ' ITEM, CTT_CUSTO CUSTO, CT1_CONTA CONTA, "
Else
	cQuery := " SELECT 'CT3' ALIAS,  ' ' ITEM, CTT_CUSTO CUSTO, CT1_CONTA CONTA, "
EndIf
	
cQuery += "   	CT1.CT1_NORMAL NORMAL, CT1.CT1_RES CTARES, CT1.CT1_CTASUP SUPERIOR, CT1.CT1_CLASSE TIPOCONTA, "
cQuery += "   	CTT.CTT_RES CCRES, CTT.CTT_CCSUP CCSUP,  CTT.CTT_CLASSE TIPOCC, "
cQuery += "   	' ' ITEMRES, ' ' TIPOITEM, "

If lCT1EXDTFIM
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " ' ' CTDDTEXSF, "
EndIf
If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC, ' ' DESCITEM, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, CTT_DESC01 DESCCC01, ' ' DESCITEM, ' ' DESCIT01, "
EndIf

cQuery += cCampUSU									//// ADICIONA OS CAMPOS DO FILTRO DE USUARIO NA QUERY

cQuery += "   (SELECT SUM(CT4_DEBITO) "
cQuery += "   		 		FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   				AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   				AND CT4_CUSTO = CTT.CTT_CUSTO  "
cQuery += "   				AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += "   				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   				AND CT4.D_E_L_E_T_ = '') SALDOANTDB, "

cQuery += "   	  		(SELECT SUM(CT4_CREDIT) "
cQuery += "   	  			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   	  			AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   	  			AND CT4_CUSTO = CTT.CTT_CUSTO  "
cQuery += "   	 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += "   				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '') SALDOANTCR, "

cQuery += "   	  		(SELECT SUM(CT4_DEBITO) "
cQuery += "   			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   	  			AND CT4_CONTA	= CT1.CT1_CONTA "
cQuery += "   	  			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   				AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '') SALDODEB, "

cQuery += "   	  		(SELECT SUM(CT4_CREDIT) "
cQuery += "   	  			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   	  			AND CT4_CONTA	= CT1.CT1_CONTA "
cQuery += "   	  			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   	  			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += "  		,(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA	= CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') SLDLPANTDB, "  

	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA	= CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') SLDLPANTCR, "  

	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA	= CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') MOVLPDEB, "

	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA	= CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') MOVLPCRD "

EndIf
	
cQuery += "   	  	FROM "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1"
cQuery += "   	  	WHERE CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += "   		AND CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += "   	  	AND CT1_CLASSE = '2' "
cQuery += "   	  	AND CT1.D_E_L_E_T_ = '' "
cQuery += "   	  	AND CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += "   		AND CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += "   	  	AND CTT_CLASSE = '2' "
cQuery += "   	  	AND CTT.D_E_L_E_T_ = '' "

	
If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CT1.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif
If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CTT.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif

cQuery += "   	  	AND ((SELECT SUM(CT4_CREDIT) "
cQuery += "   	 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   	  			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   	  			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   	  			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += "	 				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '')<> 0 OR

cQuery += "   	  		(SELECT SUM(CT4_DEBITO) "
cQuery += "   	 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += "   	  			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   	  			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   	  			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += "	 				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '')<> 0 OR

cQuery += "   	  		(SELECT SUM(CT4_CREDIT) "
cQuery += "   	 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "          
cQuery += "   	  			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   	  			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   	 			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "	 				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '')<> 0 OR

cQuery += "   	  		(SELECT SUM(CT4_DEBITO) "
cQuery += "   	 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   				WHERE  " + cQryFil
	cQuery += "   				AND CT4_MOEDA = '"+cMoeda+"' "
Else
	cQuery += "   				WHERE CT4_MOEDA = '"+cMoeda+"' "
Endif
cQuery += "   				AND CT4_TPSALD = '"+cTpSald+"' "          
cQuery += "   	  			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   	  			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   	 			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "	 				AND CT4_ITEM IN ( SELECT CTD.CTD_ITEM " ;
                                            + " FROM " + RetSqlName("CTD")+" CTD " ;
                                           + " WHERE CTD_FILIAL = '" + xFilial( "CTD" ) + "' ";
											+ " AND CTD.CTD_ITEM BETWEEN '" + cItemIni + "' AND '" + cItemFim + "' ";
											+ " AND CTD_CLASSE = '2' ";
											+ " AND CTD.D_E_L_E_T_ = '' )"
cQuery += "   	  			AND CT4.D_E_L_E_T_ = '')<> 0 ) "

/////////////////////////////////////////////////////////////////////////
///////////////// FILTRA OS CENTROS DE CUSTO + ITEM//////////////////////
/////////////////////////////////////////////////////////////////////////

cQuery += "   	UNION  "
                
If TCGetDb() == "POSTGRES"		
	cQuery += " SELECT CHAR(3) 'CT4' ALIAS, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA, "
Else	
	cQuery += " SELECT 'CT4' ALIAS, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA, "
EndIf
cQuery += "   		CT1.CT1_NORMAL NORMAL, CT1.CT1_RES CTARES, CT1.CT1_CTASUP SUPERIOR, CT1.CT1_CLASSE TIPOCONTA, "
cQuery += "   		CTT.CTT_RES CCRES, CTT.CTT_CCSUP CCSUP,  CTT.CTT_CLASSE TIPOCC, "
cQuery += "   		CTD.CTD_RES ITEMRES, CTD.CTD_CLASSE TIPOITEM, "

If lCT1EXDTFIM
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf
If CtbExDtFim("CTD") 
	cQuery += " CTD_DTEXSF CTDDTEXSF, "
EndIf                           

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC,  CTD_DESC01 DESCITEM, "
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, CTT_DESC01 DESCCC01, CTD_DESC01 DESCIT01, CTD_DESC"+cMoeda+" DESCITEM, "
EndIf

cQuery += cCampUSU									//// ADICIONA OS CAMPOS DO FILTRO DE USUARIO NA QUERY

cQuery += "   		(SELECT SUM(CT4_DEBITO)  "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4  "
If !lTodasFil
	cQuery += "   			WHERE  " + cQryFil
	cQuery += "   			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += "   			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += "   			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
cQuery += "   			AND CT4_DATA < '"+DTOS(dDataIni)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') SALDOANTDB, "
cQuery += "   		(SELECT SUM(CT4_CREDIT) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   			WHERE  " + cQryFil
	cQuery += "   			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += "   			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += "   			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
cQuery += "   			AND CT4_DATA < '"+DTOS(dDataIni)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') SALDOANTCR, "
cQuery += "   		(SELECT SUM(CT4_DEBITO) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   			WHERE  " + cQryFil
	cQuery += "   			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += "   			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += "   			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
cQuery += "   			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') SALDODEB, "
cQuery += "   		(SELECT SUM(CT4_CREDIT) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   			WHERE  " + cQryFil
	cQuery += "   			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += "   			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += "   			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
cQuery += "   			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') SALDOCRD "

If lImpAntLP
	cQuery += " 	,(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') SLDLPANTDB, "  	
	cQuery += " 	(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') SLDLPANTCR, "  	
	cQuery += " 	(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') MOVLPDEB, "
	cQuery += " 	(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	Else
		cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"' "
	Endif
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += "   			AND CT4_CONTA = CT1.CT1_CONTA "
	cQuery += "   			AND CT4_CUSTO = CTT.CTT_CUSTO "
	cQuery += "   			AND CT4_ITEM = CTD.CTD_ITEM "
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') MOVLPCRD "
EndIf
cQuery += "   	FROM "+RetSqlName("CT1")+" CT1, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CTD")+" CTD "
cQuery += "   	  	WHERE CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += "   		AND CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += "   	  	AND CT1_CLASSE = '2' "
cQuery += "   	  	AND CT1.D_E_L_E_T_ = '' "

cQuery += "   	  	AND CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += "   		AND CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += "   	  	AND CTT_CLASSE = '2' "
cQuery += "   	  	AND CTT.D_E_L_E_T_ = '' "

cQuery += "   	  	AND CTD_FILIAL = '"+xFilial("CTD")+"' "
cQuery += "   		AND CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += "   	  	AND CTD_CLASSE = '2' "
cQuery += "   	  	AND CTD.D_E_L_E_T_ = '' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CT1.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif
If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CTT.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      
If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND CTD.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += "   	AND ((SELECT SUM(CT4_DEBITO) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += "   			WHERE  " + cQryFil
	cQuery += "   			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += "   			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += "   			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   			AND CTD.CTD_ITEM = CT4_ITEM "
cQuery += "   			AND CT4_DATA < '"+DTOS(dDataIni)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') <> 0 "
cQuery += "   		OR (SELECT SUM(CT4_CREDIT) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   			AND CTD.CTD_ITEM = CT4_ITEM "
cQuery += "   			AND CT4_DATA < '"+DTOS(dDataIni)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') <> 0 "
cQuery += "   		OR (SELECT SUM(CT4_DEBITO) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   			AND CTD.CTD_ITEM = CT4_ITEM "
cQuery += "   			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ')<> 0 "
cQuery += "   		OR (SELECT SUM(CT4_CREDIT) "
cQuery += "   			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"'  "
Else
	cQuery += " 			WHERE CT4_MOEDA = '"+cMoeda+"'  "
Endif
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"'  "
cQuery += "   			AND CT1.CT1_CONTA = CT4_CONTA "
cQuery += "   			AND CTT.CTT_CUSTO = CT4_CUSTO "
cQuery += "   			AND CTD.CTD_ITEM = CT4_ITEM "
cQuery += "   			AND CT4_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
cQuery += "   			AND CT4.D_E_L_E_T_ = ' ') <> 0 ) "

IF "DB2"$TcGetDB() 
	cQuery += " FOR READ ONLY "
Else
	cQuery := ChangeQuery(cQuery)		   
Endif

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

If lCT1EXDTFIM 
	TcSetField("TRBTMP","CT1DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXIS","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLIN","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLFI","D",8,0)
EndIf

If CtbExDtFim("CTD") 
	TcSetField("TRBTMP","CTDDTEXSF","D",8,0)	
EndIf

If CtbExDtFim("CTT") 
	TcSetField("TRBTMP","CTTDTEXSF","D",8,0)	
EndIf


RestArea(aAreaQry)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb3CtaSup ³Autor  ³ Simone Mie Sato       ³ Data ³ 12.08.04 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas de c.custo/conta/item             			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb3CtaSup(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias	= Alias a ser utilizado             	               		 ³±±
±±³          ³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb3CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)
		
Local aSaveArea	:= GetArea()				
Local cCadAlias	:= ""
Local cCodSup	:= ""     
Local cCodEnt	:= ""
Local cConta	:= ""
Local cDescCta	:= ""
Local cOutEnt	:= ""
Local cEntSup	:= ""
Local cDescEnt	:= ""
Local cSeek		:= ""
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0
Local nMovimento:= 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nsaldoAtuC:= 0
Local nRegTmp	:= 0
Local nMeter	:= 0
local cCpoSup	:= ""

dbSelectArea("cArqTmp")	
dbGoTop()  
If ValType(oMeter) == "O"
	nMeter	:= 0
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf
While!Eof()                                 
	If cAlias == "CT4"     
		If cHeader == "CTT"			
			//Somar somente o que for do CT3 => para nao duplicar os valores do CT4 com CT3.			
			If !Empty(cArqTmp->ITEM)
				dbSkip()
				Loop
			EndIf						
		EndIf
	EndIf                                            

	nSaldoAnt:= SALDOANT
	nSaldoAtu:= SALDOATU
	nSaldoDeb:= SALDODEB
	nSaldoCrd:= SALDOCRD   
	nMovimento:= MOVIMENTO

	nRegTmp := Recno()      
	
	If cAlias == 'CT4'      	   
		If cHeader == "CTT"		   
			cCadastro := "CTT"
			cEntid 	 := cArqTmp->CUSTO
			cCodRes	 := cArqTmp->CCRES
			cTipoEnt := cArqTmp->TIPOCC
			cDescEnt := cArqTmp->DESCCC			
			cCpoSup	 := "CTT_CCSUP"	   
		EndIf		
	EndIf
	


	DbSelectArea(cCadastro)
	cEntidG := cEntid
	dbSetOrder(1)
	MsSeek(xFilial(cCadastro)+cEntidG)
		
	While !Eof() .And. &(cCadastro + "->" + cCadastro + "_FILIAL") == xFilial()
		
        nReg := cArqTmp->(Recno())
        
		dbSelectArea("CT1")	
		dbSetOrder(1)      
		cContaSup := cArqTmp->CONTA
		MsSeek(xFilial("CT1")+ cContaSup)
		
		If cEntid = cEntidG
			cContaSup := CT1->CT1_CTASUP
			MsSeek(xFilial("CT1")+ cContaSup)
		Endif
		
		While !Eof() .And. CT1->CT1_FILIAL == xFilial()
	
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif
	
			cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC"+cMoeda)
			If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
				cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC01")
			Endif
			cCodRes  := &(cCadastro + "->" + cCadastro + "_RES")
			cTipoEnt := &(cCadastro + "->" + cCadastro + "_CLASSE")
	
			dbSelectArea("cArqTmp")
			dbSetOrder(1)      
			If ! MsSeek(cEntidG+cContaSup)
				dbAppend()
				Replace CONTA		With cContaSup	
				Replace DESCCTA 	With cDesc
				Replace NORMAL   	With CT1->CT1_NORMAL
				Replace TIPOCONTA	With CT1->CT1_CLASSE
				Replace GRUPO		With CT1->CT1_GRUPO
				Replace CTARES		With CT1->CT1_RES
				Replace SUPERIOR	With CT1->CT1_CTASUP
				Replace ESTOUR 		With CT1->CT1_ESTOUR

				If cAlias == 'CT4'
					If cHeader == "CTT"					
						Replace CUSTO With cEntidG		 
						Replace CCRES With cCodRes
						Replace TIPOCC With cTipoEnt
						Replace DESCCC With cDescEnt
				        If !Empty(cArqTmp->ITEM)
							dbSelectArea("CTD")        
							dbSetOrder(1)
							If MsSeek(xFilial()+cArqTmp->ITEM)
								Replace ITEM With cArqTmp->ITEM
							    Replace ITEMRES With CTD->CTD_RES
							    If cMoeda == '01'
					    			Replace DESCITEM With CTD->CTD_DESC01
					    		Else 
					    			If !Empty(&("CTD->CTD_DESC"+cMoeda))
						    			Replace DESCITEM With &("CTD->CTD_DESC"+cMoeda)
						    		Else
						    			Replace DESCITEM With CTD->CTD_DESC01					    			
					    		    EndIf
					    		EndIf
    	    				EndIf
  						EndIf				    
					 EndIf
				EndIf
			EndIf    
			dbSelectArea("cArqTmp")
			Replace	 SALDOANT With SALDOANT + nSaldoAnt
			Replace  SALDOATU With SALDOATU + nSaldoAtu
			Replace  SALDODEB With SALDODEB + nSaldoDeb
			Replace  SALDOCRD With SALDOCRD + nSaldoCrd
			If !lNImpMov
				Replace MOVIMENTO With MOVIMENTO + nMovimento
			Endif
	   		
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP) //.And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf
	
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(cContaSup) .And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
			EndIf		
			MsSeek(xFilial("CT1")+ cContaSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nReg)
		DbSelectArea(cCadastro)
		cEntidG := &cCpoSup
		If Empty(cEntidG)		// Ultimo Nivel gerencial
			Exit
		EndIf
		MsSeek(xFilial(cCadastro)+cEntidG)
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"	
	   		oMeter:Set(nMeter)					
	  	EndIf
  	EndIf
EndDo

RestArea(aSaveArea)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbCta2Ent ³Autor  ³ Simone Mie Sato       ³ Data ³ 17.08.04 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao das entidades analiticas no arq. temporario para codebase     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbCta2Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                            			 ³±±
±±³          ³ oText 	  = Controle da regua                             			 ³±±
±±³          ³ oDlg  	  = Janela                                        			 ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                			 ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 			 ³±±
±±³          ³ dDataFim   = Data Final de processamento                   			 ³±±
±±³          ³ cContaIni  = Codigo Conta Inicial                          			 ³±±
±±³          ³ cContaFim  = Codigo Conta Final                            			 ³±±
±±³          ³ cCCIni     = Codigo C.Custo Inicial                        			 ³±±
±±³          ³ cCCFim     = Codigo C.Custo Final                          			 ³±±
±±³          ³ cItemIni   = Codigo Item Inicial                           			 ³±±
±±³          ³ cItemFim   = Codigo Item Final                             			 ³±±
±±³          ³ cClVlIni   = Codigo Cl.Valor Inicial                       			 ³±±
±±³          ³ cClVlFim   = Codigo Cl.Valor Final                         			 ³±±
±±³          ³ cMoeda     = Moeda		                                  			 ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados           			 ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros            			 ³±±
±±³          ³ nTamCta    = Tamanho da conta                            			 ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          			 ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  			 ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    			 ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            			 ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   			 ³±±
±±³          ³ cAlias     = Alias para regua       	                      			 ³±±
±±³          ³ cHeader    = Entidade do cabecalho do relatorio            			 ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     			 ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                   			 ³±±
±±³          ³ lItem      = Considera Item Contabil?                     			 ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                   			 ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico			 ³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)           			 ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)             			 ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)          			 ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)             			 ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?         			 ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                  			 ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             		   	 ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbCta2Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
					cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
					cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
					lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
					nDivide,lVlrZerado)				
					
Local aSaveArea	:= GetArea()
Local aSaldoAnt	:= {}
Local aSaldoAtu	:= {}

Local cConta	:= ""
Local cCusto	:= ""
Local cItem		:= ""
Local cDescCta	:= ""
Local cDescCC	:= ""
Local cDescItem	:= ""

Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0 
Local nSldAnt		:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0 
Local nSldAtu		:= 0
Local nSaldoDeb		:= 0 
Local nSaldoCrd		:= 0 
Local nMovimento	:= 0 
Local nTamItem		:= Len(CriaVar("CTD_ITEM"))
Local nCont			:= 0 

Local lCT1EXDTFIM	:= CtbExDtFim("CT1")

If cAlias == "CT4"		//Se for Balancete C.C x Cta x Item
	If cHeader == "CTT"    	
	
		dbSelectArea("CTT")
		dbSetOrder(1) 
		MsSeek(xFilial()+cCCIni,.T.)
		While !Eof() .And. CTT->CTT_FILIAL == xFilial() .And. CTT->CTT_CUSTO <= cCCFim
		
			If CTT->CTT_CLASSE == "1"
				dbSkip()
				Loop
			EndIf
					
			cCusto	:= CTT->CTT_CUSTO
			cDescCC := &("CTT->CTT_DESC"+cMoeda)
				
			If Empty(cDescCC)// Caso nao preencher descricao da moeda selecionada
				cDescCC := CTT->CTT_DESC01
			Endif			
			
			dbSelectArea("CT1")
			dbSetOrder(1)
			MsSeek(xFilial()+cContaIni,.T.)
			
			While !Eof() .And. CT1->CT1_FILIAL == xFilial() .And. CT1->CT1_CONTA <= cContaFim
			
				If CT1->CT1_CLASSE == "1"
					dbSkip()
					Loop
				EndIf
				
				If lCT1EXDTFIM
					//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
					//relatorio for maior, nao ira imprimir a entidade. 
					If !CtbVlDtFim("CT1",dDataIni) 
						dbSelectArea("CT1")
						dbSkip()
						Loop													
					EndIf
				EndIf				
								
				cConta	:= CT1->CT1_CONTA				
				
				cDescCta := &("CT1->CT1_DESC"+cMoeda)
				
				If Empty(cDescCta)// Caso nao preencher descricao da moeda selecionada
					cDescCta := CT1->CT1_DESC01
				Endif

				aSaldoAnt := SaldoCT3(	cConta,cCusto,dDataIni,cMoeda,cSaldos,,	lImpAntLP,dDataLP)
				aSaldoAtu := SaldoCT3(	cConta,cCusto,dDataFim,cMoeda,cSaldos,,	lImpAntLP,dDataLP)

				nSaldoAntD 	:= aSaldoAnt[7]
				nSaldoAntC 	:= aSaldoAnt[8]
				nSldAnt		:= nSaldoAntC - nSaldoAntD
	
				nSaldoAtuD 	:= aSaldoAtu[4]
				nSaldoAtuC 	:= aSaldoAtu[5]          
				nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
				nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
				nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
				
			    If nDivide > 1
					nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
					nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
				EndIf
			
				nMovimento	:= nSaldoCrd-nSaldoDeb

				If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
					(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
					dbSkip()
					Loop
				EndIf				
		
				dbSelectArea("cArqTmp")
				dbSetOrder(1)	
				If !MsSeek(cCusto+cConta+Space(nTamItem))
					dbAppend()
					Replace CONTA 		With CT1->CT1_CONTA
					Replace DESCCTA		With cDescCta
 					Replace NORMAL    	With CT1->CT1_NORMAL
	 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
					Replace GRUPO		With CT1->CT1_GRUPO
					Replace CTARES      With CT1->CT1_RES
					Replace SUPERIOR    With CT1->CT1_CTASUP
					Replace ESTOUR 		With CT1->CT1_ESTOUR
					Replace CUSTO		With cCusto
					Replace CCRES		With CTT->CTT_RES
					Replace TIPOCC  	With CTT->CTT_CLASSE
					Replace DESCCC		With cDescCC
				Endif   

		
				If nDivide > 1
					For nCont := 1 To Len(aSaldoAnt)
						aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
					Next nCont
					For nCont := 1 To Len(aSaldoAtu)
						aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
					Next nCont	
				EndIf	
				
				dbSelectArea("cArqTmp")
				dbSetOrder(1)
				Replace SALDOANT With aSaldoAnt[6]
				Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
	
				Replace  SALDODEB With nSaldoDeb				// Saldo Debito
				Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
				If !lNImpMov
					Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
				Endif              
			
				If lItem				
					dbSelectArea("CTD")
					dbSetOrder(1)	//Codigo de Item
					MsSeek(xFilial()+cItemIni,.T.)
					While !Eof() .And. CTD->CTD_FILIAL == xFilial() .And. CTD->CTD_ITEM <= cItemFim
						
						If CTD->CTD_CLASSE == "1"
							dbSkip()
							Loop
						EndIf           
						
						If CtbExDtFim("CTD") 
							//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
							//relatorio for maior, nao ira imprimir a entidade. 
							If !CtbVlDtFim("CTD",dDataIni) 
								dbSelectArea("CTD")
								dbSkip()
								Loop													
							EndIf
						EndIf	                
						
						cItem	:= CTD->CTD_ITEM								
						
						cDescItem := &("CTD->CTD_DESC"+cMoeda)
					
						If Empty(cDescItem)// Caso nao preencher descricao da moeda selecionada
							cDescItem := CTD->CTD_DESC01
						Endif								
						
						aSaldoAnt := SaldoCT4(	cConta,cCusto,cItem,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
						aSaldoAtu := SaldoCT4(	cConta,cCusto,cItem,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)
	
						nSaldoAntD 	:= aSaldoAnt[7]
						nSaldoAntC 	:= aSaldoAnt[8]
						nSldAnt		:= nSaldoAntC - nSaldoAntD
		
						nSaldoAtuD 	:= aSaldoAtu[4]
						nSaldoAtuC 	:= aSaldoAtu[5]          
						nSldAtu		:= nSaldoAtuC - nSaldoAtuD
		
						nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
						nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
					
					    If nDivide > 1
							nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
							nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
						EndIf
				
						nMovimento	:= nSaldoCrd-nSaldoDeb
	
						If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
							(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
							dbSkip()
							Loop
						EndIf				
			
						dbSelectArea("cArqTmp")
						dbSetOrder(1)	
						If !MsSeek(cCusto+cConta+cItem)
							dbAppend()
							Replace CONTA 		With CT1->CT1_CONTA
							Replace DESCCTA		With cDescCta
		 					Replace NORMAL    	With CT1->CT1_NORMAL
			 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
							Replace GRUPO		With CT1->CT1_GRUPO
							Replace CTARES      With CT1->CT1_RES
							Replace SUPERIOR    With CT1->CT1_CTASUP
							Replace ESTOUR 		With CT1->CT1_ESTOUR
							Replace CUSTO		With cCusto
							Replace CCRES		With CTT->CTT_RES
							Replace TIPOCC  	With CTT->CTT_CLASSE
							Replace DESCCC		With cDescCC
							Replace ITEM		With cItem
							Replace DESCITEM	With cDescItem					
						Endif   
					
						If nDivide > 1
							For nCont := 1 To Len(aSaldoAnt)
								aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
							Next nCont
							For nCont := 1 To Len(aSaldoAtu)
								aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
							Next nCont	
						EndIf	
						
						dbSelectArea("cArqTmp")
						dbSetOrder(1)
						Replace SALDOANT With aSaldoAnt[6]
						Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
		    	
						Replace  SALDODEB With nSaldoDeb				// Saldo Debito
						Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
						If !lNImpMov
							Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
						Endif              								            
				
						dbSelectArea("CTD")	
						dbSkip()           
					End
				EndIf			
				dbSelectArea("CT1")
		 		dbSkip()		
			End																
			dbSelectArea("CTT")
			dbSkip() 
		End
    EndIf
EndIf

RestArea(aSaveArea)

Return()
					
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTIBln4EntºAutor  ³Simone Mie Sato     º Data ³  06/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos CC x Conta º±±
±±º          ³x Item X Cl.Valor                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
					cClVlIni,cClVlFim,cMoeda,cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil,aTmpFil,cTmpArq,nLimTmp)
					

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CTY_DEBITO")
LOCAL lCT1EXDTFIM	:= CtbExDtFim("CT1") 

Local cQryFilCT3	:= ""
Local cQryFilCT4	:= ""
Local cQryFilCTI	:= ""
Local cTmpCT3Fil
Local cTmpCT4Fil
Local cTmpCTIFil
Local aStruTmp01 	:= {}
Local cTabTemp 		:= CriaTrab( , .F.)
Local cAtucAlias 	:= Alias()
Local nX
Local nTamCta 		:= Len(CriaVar("CT1->CT1_DESC"+cMoeda))
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
Local aCtbMoeda		:= {}
Local nDecimais		:= 0
Local cNomeCpo
Local nPosCpo

DEFAULT aSelFil		:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil		:= {}
DEFAULT cTmpArq     := ""
DEFAULT nLimTmp		:= 10

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFilCT3 := " CT3_FILIAL " + GetRngFil( aSelFil, "CT3", .T., @cTmpCT3Fil, nLimTmp )
	aAdd(aTmpFil, cTmpCT3Fil)
	cQryFilCT4 := " CT4_FILIAL " + GetRngFil( aSelFil, "CT4", .T., @cTmpCT4Fil, nLimTmp )
	aAdd(aTmpFil, cTmpCT4Fil)
	cQryFilCTI := " CTI_FILIAL " + GetRngFil( aSelFil, "CTI", .T., @cTmpCTIFil, nLimTmp )
	aAdd(aTmpFil, cTmpCTIFil)
Endif

cTpSald := Alltrim(cTpSald)

If TCGetDb() == "POSTGRES"		
	cQuery := " SELECT CHAR(3) 'CT3' ALIAS,  ' ' CLVL, ' ' ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
Else
	cQuery := " SELECT 'CT3' ALIAS,  '' CLVL, ' ' ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
EndIf

cQuery += " 	CT1_CTASUP SUPERIOR, CTT_RES CCRES, CTT_CCSUP CCSUP, CT1_CLASSE TIPOCONTA, CTT_CLASSE TIPOCC, "
cQuery += " 	' ' ITEMRES, ' ' TIPOITEM, ' ' CLVLRES, ' ' CLSUP,' ' TIPOCLVL, "

If lCT1EXDTFIM
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " ' ' CTDDTEXSF, "
EndIf
If ctbExDtFim("CTH")
	cQuery += " ' ' CTHDTEXSF, "
EndIf

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC, ' ' DESCITEM, ' ' DESCCLVL, "
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, CTT_DESC01 DESCCC01, ' ' DESCITEM, ' ' DESCIT01,  ' ' DESCCLVL, ' ' DESCCV01,"
EndIf
aAdd(aStruTmp01, { "ALIAS"		, "C", 3, 0 } )
aAdd(aStruTmp01, { "CLVL"		, "C", Len(CTH->CTH_CLVL) 	, 0 } )
aAdd(aStruTmp01, { "ITEM"		, "C", Len(CTD->CTD_ITEM)	, 0 } )
aAdd(aStruTmp01, { "CUSTO"		, "C", Len(CTT->CTT_CUSTO)	, 0 } )
aAdd(aStruTmp01, { "CONTA"		, "C", Len(CT1->CT1_CONTA)	, 0 } )
aAdd(aStruTmp01, { "NORMAL"		, "C", Len(CT1->CT1_NORMAL)	, 0 } )
aAdd(aStruTmp01, { "CTARES"		, "C", Len(CT1->CT1_CONTA)	, 0 } )
aAdd(aStruTmp01, { "SUPERIOR"	, "C", Len(CT1->CT1_CONTA)	, 0 } )
aAdd(aStruTmp01, { "CCRES"		, "C", Len(CTT->CTT_CUSTO)	, 0 } )
aAdd(aStruTmp01, { "CCSUP"		, "C", Len(CTT->CTT_CUSTO)	, 0 } )
aAdd(aStruTmp01, { "TIPOCONTA"	, "C", Len(CT1->CT1_CLASSE)	, 0 } )
aAdd(aStruTmp01, { "TIPOCC"		, "C", Len(CTT->CTT_CLASSE)	, 0 } )
aAdd(aStruTmp01, { "ITEMRES"	, "C", Len(CTD->CTD_ITEM)	, 0 } )
aAdd(aStruTmp01, { "TIPOITEM"	, "C", Len(CTD->CTD_CLASSE)	, 0 } )
aAdd(aStruTmp01, { "CLVLRES"	, "C", Len(CTH->CTH_CLVL)	, 0 } )
aAdd(aStruTmp01, { "CLSUP"		, "C", Len(CTH->CTH_CLVL)	, 0 } )
aAdd(aStruTmp01, { "TIPOCLVL"	, "C", Len(CTH->CTH_CLASSE)	, 0 } )
If lCT1EXDTFIM
	aAdd(aStruTmp01, { "CT1DTEXSF"	, "C", 8					, 0 } )
EndIf
If CtbExDtFim("CTT") 
	aAdd(aStruTmp01, { "CTTDTEXSF"	, "C", 8					, 0 } )
EndIf                           
If ctbExDtFim("CTD")
	aAdd(aStruTmp01, { "CTDDTEXSF"	, "C", 8					, 0 } )
EndIf
If ctbExDtFim("CTH")
	aAdd(aStruTmp01, { "CTHDTEXSF"	, "C", 8					, 0 } )
EndIf
If cMoeda == '01'
	aAdd(aStruTmp01, { "DESCCTA"	, "C", nTamCta				, 0 } )
	aAdd(aStruTmp01, { "DESCCC"		, "C", nTamCC				, 0 } )
	aAdd(aStruTmp01, { "DESCITEM"	, "C", nTamItem				, 0 } )
	aAdd(aStruTmp01, { "DESCCLVL"	, "C", nTamClVl				, 0 } )
Else
	aAdd(aStruTmp01, { "DESCCTA"	, "C", nTamCta				, 0 } )
	aAdd(aStruTmp01, { "DESCCC"		, "C", nTamCC				, 0 } )
	aAdd(aStruTmp01, { "DESCCTA01"	, "C", nTamCta				, 0 } )
	aAdd(aStruTmp01, { "DESCCC01"	, "C", nTamCC				, 0 } )
	aAdd(aStruTmp01, { "DESCITEM"	, "C", nTamItem				, 0 } )
	aAdd(aStruTmp01, { "DESCIT01"	, "C", nTamItem				, 0 } )
	aAdd(aStruTmp01, { "DESCCLVL"	, "C", nTamClVl				, 0 } )
	aAdd(aStruTmp01, { "DESCCV01"	, "C", nTamClVl				, 0 } )
EndIf

cQuery += " 	(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFilCT3
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO  "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTDB, "
aAdd(aStruTmp01, { "SALDOANTDB", "N", 17, nDecimais } )

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
	Else
		cQuery += " 			WHERE ARQ2.CTT_CUSTO = CT3_CUSTO "
	Endif
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
	aAdd(aStruTmp01, { "SLDLPANTDB", "N", 17, nDecimais } )
EndIf

cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTCR, "
aAdd(aStruTmp01, { "SALDOANTCR", "N", 17, nDecimais } )

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO  "
	Else
		cQuery += " 			WHERE ARQ2.CTT_CUSTO = CT3_CUSTO  "
	Endif
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
	aAdd(aStruTmp01, { "SLDLPANTCR", "N", 17, nDecimais } )
EndIf

cQuery += " 		(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDODEB, "
aAdd(aStruTmp01, { "SALDODEB", "N", 17, nDecimais } )

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "	
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
	aAdd(aStruTmp01, { "MOVLPDEB", "N", 17, nDecimais } )
EndIf

cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOCRD "
aAdd(aStruTmp01, { "SALDOCRD", "N", 17, nDecimais } )

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CT3_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "	
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
	aAdd(aStruTmp01, { "MOVLPCRD", "N", 17, nDecimais } )
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTT")+" ARQ2 "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ2.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ2.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "    
cQuery += " 	AND ((SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "
cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT3_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "	
cQuery += " 		(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '')<> 0 "
cQuery += " 	OR "		
cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT3
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTT_CUSTO = CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT3_CONTA "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 )"		
cQuery += " UNION "
If TCGetDb() == "POSTGRES"		
	cQuery += " SELECT CHAR(3) 'CT4' ALIAS,' ' CLVL, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
Else	
	cQuery += " SELECT 'CT4' ALIAS, ' ' CLVL, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
EndIf
cQuery += " 	CT1_CTASUP SUPERIOR, CTT_RES CCRES, CTT_CCSUP CCSUP, CT1_CLASSE TIPOCONTA, CTT_CLASSE TIPOCC, "
cQuery += " 	CTD_RES ITEMRES, CTD_CLASSE TIPOITEM, ' ' CLVLRES, ' ' CLSUP, ' ' TIPOCLVL, "
If CtbExDtFim("CT1") 
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " CTD_DTEXSF CTDDTEXSF, "
EndIf
If ctbExDtFim("CTH")
	cQuery += " ' ' CTHDTEXSF, "
EndIf

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC,  CTD_DESC01 DESCITEM, ' ' DESCCLVL, "
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, "
	cQuery += "     CTT_DESC01 DESCCC01, CTD_DESC01 DESCIT01, CTD_DESC"+cMoeda+" DESCITEM, "                                                   	
	cQuery += " 	' ' DESCV01, ' ' DESCCLVL, " 
EndIf                         

cQuery += " 	(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTDB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += "				AND ARQ3.CTD_ITEM = CT4_ITEM "
	Else
		cQuery += " 			WHERE ARQ3.CTD_ITEM = CT4_ITEM "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf

cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
	Else
		cQuery += " 			WHERE ARQ3.CTD_ITEM = CT4_ITEM  "
	Endif
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO  "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf

cQuery += " 		(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "	
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
EndIf

cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "	
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf
cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTT")+" ARQ2, "+RetSqlName("CTD")+" ARQ3 "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ2.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ2.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ3.CTD_FILIAL = '"+xFilial("CTD")+"' "
cQuery += " 	AND ARQ3.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cquery += " 	AND ARQ3.CTD_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ3.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "    
cQuery += "		AND ARQ3.D_E_L_E_T_ = '' "
cQuery += " 	AND ((SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "
cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "	
cQuery += " 		(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '')<> 0 "
cQuery += " 	OR "		
cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCT4
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ3.CTD_ITEM = CT4_ITEM  "
cQuery += " 			AND ARQ2.CTT_CUSTO = CT4_CUSTO "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CT4_CONTA "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 )"

If Alltrim(Upper(FunName())) == "CTBC060"
	//cria arquivo temporario no banco para ser populado com resultado da query
	cAtucAlias := Alias()
	cTmpArq     := cTabTemp
	MsCreate( cTabTemp, aStruTmp01, "TOPCONN")
	Sleep(1000)
	dbUseArea(.T., "TOPCONN", cTabTemp, cTabTemp/*cAlias*/, .T., .F.)
	
	//LACO PARA POPULAR A TABELA TEMPORARIA COM RESULT DA QUERY ACIMA
	If Select("TRB_TMP1") > 0
		dbSelectArea("TRB_TMP1")
		dbCloseArea()
	Endif

	IF "DB2"$TcGetDB() 
		cQuery += " FOR READ ONLY "
	Else
		cQuery := ChangeQuery(cQuery)		   
	Endif
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB_TMP1",.T.,.F.)
	While TRB_TMP1->( ! Eof() )
	
		dbSelectArea( cTabTemp )
		RecLock( cTabTemp, .T. )//inclui registro vazio na tabela temporaria
		For nX := 1 to FCOUNT()
			cNomeCpo := FieldName(nX)  //nome do campo da tabela temporaria
			//pesquisa na query a posicao do campo		
			If ( nPosCpo := TRB_TMP1->( FieldPos(cNomeCpo) ) ) > 0
				//atribui ao campo nX Tab Temporaria o conteudo da query	
				FieldPut(nX, TRB_TMP1->( FieldGet(nPosCpo) ) )
			EndIf
		Next
		MsUnlock()
	
		dbSelectArea("TRB_TMP1")
		TRB_TMP1->( dbSkip() )
	EndDo
	
	dbSelectArea("TRB_TMP1")
	dbCloseArea()
	
	dbSelectArea( cTabTemp )
	cQuery := " SELECT "
	For nX := 1 TO FCOUNT()
		cQuery += Alltrim(FieldName(nX)) +If(nX < FCOUNT(), ", ", " ")
	Next
	cQuery += " FROM "+cTabTemp
	
	dbSelectArea(cAtucAlias)
EndIf
cQuery += " UNION "
If TCGetDb() == "POSTGRES"		
	cQuery += " SELECT CHAR(3) 'CTI' ALIAS, CTH_CLVL CLVL, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
Else	
	cQuery += " SELECT 'CTI' ALIAS, CTH_CLVL CLVL, CTD_ITEM ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
EndIf
cQuery += " 	CT1_CTASUP SUPERIOR, CTT_RES CCRES, CTT_CCSUP CCSUP, CT1_CLASSE TIPOCONTA, CTT_CLASSE TIPOCC, "
cQuery += " 	CTD_RES ITEMRES, CTD_CLASSE TIPOITEM, CTH_RES CLVLRES, CTH_CLSUP CLSUP, CTH_CLASSE TIPOCLVL, "

If CtbExDtFim("CT1") 
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " CTD_DTEXSF CTDDTEXSF, "
EndIf
If ctbExDtFim("CTH")
	cQuery += " CTH_DTEXSF CTHDTEXSF, "
EndIf

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC,  CTD_DESC01 DESCITEM, CTH_DESC01 DESCCLVL, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, "
	cQuery += "    	CTT_DESC01 DESCCC01, CTD_DESC01 DESCIT01, CTD_DESC"+cMoeda+" DESCITEM, "
	cQuery += " 	CTH_DESC01 DESCCV01, CTH_DESC"+cMoeda+" DESCCLVL, "                                                   	
EndIf

cQuery += " 	(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  " 
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTDB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
	Else
		cQuery += " 			WHERE ARQ4.CTH_CLVL = CTI_CLVL  "	
	Endif
	cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "	
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
	Else
		cQuery += " 			WHERE ARQ4.CTH_CLVL = CTI_CLVL  "	
	Endif
	cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO  "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	  
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "		
	cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "	
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "		
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "			
	cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTT")+" ARQ2, "+RetSqlName("CTD")+" ARQ3, "
cQuery +=  		RetSqlName("CTH") + " ARQ4 "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ2.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ2.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ3.CTD_FILIAL = '"+xFilial("CTD")+"' "
cQuery += " 	AND ARQ3.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cquery += " 	AND ARQ3.CTD_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ3.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      


cQuery += " 	AND ARQ4.CTH_FILIAL = '"+xFilial("CTH")+"' "
cQuery += " 	AND ARQ4.CTH_CLVL BETWEEN '"+cClVlIni+"' AND '"+cClVlFim+"' "
cQuery += " 	AND ARQ4.CTH_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ4.CTH_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "    
cQuery += "		AND ARQ3.D_E_L_E_T_ = '' "
cQuery += "		AND ARQ4.D_E_L_E_T_ = '' "
cQuery += " 	AND ((SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE   " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "   
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE   " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "	
cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE   " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '')<> 0 "
cQuery += " 	OR "		
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE   " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ARQ3.CTD_ITEM = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 )"		
cQuery += " UNION "

If TCGetDb() == "POSTGRES"		
	cQuery += " SELECT CHAR(3) 'CTI' ALIAS, CTH_CLVL CLVL, ' '  ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
Else	
	cQuery += " SELECT 'CTI' ALIAS, CTH_CLVL CLVL, ' ' ITEM, CTT_CUSTO CUSTO,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, "
EndIf

cQuery += " 	CT1_CTASUP SUPERIOR, CTT_RES CCRES, CTT_CCSUP CCSUP, CT1_CLASSE TIPOCONTA, CTT_CLASSE TIPOCC, "
cQuery += " 	' ' ITEMRES, ' ' TIPOITEM, CTH_RES CLVLRES, CTH_CLSUP CLSUP, CTH_CLASSE TIPOCLVL, "

If CtbExDtFim("CT1") 
	cQuery += " CT1_DTEXSF CT1DTEXSF, "
EndIf
If CtbExDtFim("CTT") 
	cQuery += " CTT_DTEXSF CTTDTEXSF, "
EndIf                           
If ctbExDtFim("CTD")
	cQuery += " ' '  CTDDTEXSF, "
EndIf
If ctbExDtFim("CTH")
	cQuery += " CTH_DTEXSF CTHDTEXSF, "
EndIf

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTT_DESC01 DESCCC,  ' ' DESCITEM, CTH_DESC01 DESCCLVL, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTT_DESC"+cMoeda+" DESCCC, CT1_DESC01 DESCCTA01, "
	cQuery += "    	CTT_DESC01 DESCCC01, ' ' DESCIT01, ' '  DESCITEM, "
	cQuery += " 	CTH_DESC01 DESCCV01, CTH_DESC"+cMoeda+" DESCCLVL, "                                                   	
EndIf

cQuery += " 	(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  " 
cQuery += " 			AND ' '  = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTDB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
	Else
		cQuery += " 			WHERE ARQ4.CTH_CLVL = CTI_CLVL  "	
	Endif
	cQuery += " 			AND ' ' = CTI_ITEM "	
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
cQuery += " 			AND ' '  = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE   " + cQryFilCTI
		cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	
	Else
		cQuery += " 			WHERE ARQ4.CTH_CLVL = CTI_CLVL  "	
	Endif
	cQuery += " 			AND ' ' = CTI_ITEM "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO  "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "	  
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE  " + cQryFilCTI
		cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "		
	cQuery += " 			AND ' ' = CTI_ITEM "	
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "		
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
		cQuery += " 			WHERE   " + cQryFilCTI
		cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "			
	cQuery += " 			AND ' ' = CTI_ITEM "
	cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTT")+" ARQ2, "
cQuery +=  		RetSqlName("CTH") + " ARQ4, "
cQuery +=  		RetSqlName("CTI") + " CTI "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ2.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ2.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ4.CTH_FILIAL = '"+xFilial("CTH")+"' "
cQuery += " 	AND ARQ4.CTH_CLVL BETWEEN '"+cClVlIni+"' AND '"+cClVlFim+"' "
cQuery += " 	AND ARQ4.CTH_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ4.CTH_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE ITEM DO MESMO SETOFBOOKS
Endif                                      

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "    
cQuery += "		AND ARQ4.D_E_L_E_T_ = '' "
cQuery += " 	AND ((SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "   
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
cQuery += " 	OR "	
cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '')<> 0 "
cQuery += " 	OR "		
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFilCTI
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ4.CTH_CLVL = CTI_CLVL  "
cQuery += " 			AND ' ' = CTI_ITEM "
cQuery += " 			AND ARQ2.CTT_CUSTO = CTI_CUSTO "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 )"		

IF "DB2"$TcGetDB() 
	cQuery += " FOR READ ONLY "
Else
	cQuery := ChangeQuery(cQuery)		   
Endif

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	


RestArea(aAreaQry)

Return				         

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbCta3Ent ³Autor  ³ Simone Mie Sato       ³ Data ³ 14.10.04 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao das entidades analiticas no arq. temporario para codebase     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbCta3Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                            			 ³±±
±±³          ³ oText 	  = Controle da regua                             			 ³±±
±±³          ³ oDlg  	  = Janela                                        			 ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                			 ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 			 ³±±
±±³          ³ dDataFim   = Data Final de processamento                   			 ³±±
±±³          ³ cContaIni  = Codigo Conta Inicial                          			 ³±±
±±³          ³ cContaFim  = Codigo Conta Final                            			 ³±±
±±³          ³ cCCIni     = Codigo C.Custo Inicial                        			 ³±±
±±³          ³ cCCFim     = Codigo C.Custo Final                          			 ³±±
±±³          ³ cItemIni   = Codigo Item Inicial                           			 ³±±
±±³          ³ cItemFim   = Codigo Item Final                             			 ³±±
±±³          ³ cClVlIni   = Codigo Cl.Valor Inicial                       			 ³±±
±±³          ³ cClVlFim   = Codigo Cl.Valor Final                         			 ³±±
±±³          ³ cMoeda     = Moeda		                                  			 ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados           			 ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros            			 ³±±
±±³          ³ nTamCta    = Tamanho da conta                            			 ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          			 ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  			 ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    			 ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            			 ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   			 ³±±
±±³          ³ cAlias     = Alias para regua       	                      			 ³±±
±±³          ³ cHeader    = Entidade do cabecalho do relatorio            			 ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     			 ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                   			 ³±±
±±³          ³ lItem      = Considera Item Contabil?                     			 ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                   			 ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico			 ³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)           			 ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)             			 ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)          			 ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)             			 ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?         			 ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                  			 ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             		   	 ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbCta3Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
					cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,;
					cSaldos,aSetOfBook,nTamCta,cSegmento,cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,cHeader,;
					lCusto,lItem,lClvl,lAtSldBase,nInicio,nFinal,cFilDe,cFilAte,lImpAntLP,dDataLP,;
					nDivide,lVlrZerado)				
					
Local aSaveArea		:= GetArea()
Local aSaldoAnt		:= {}
Local aSaldoAtu		:= {}

Local cConta		:= ""
Local cCusto		:= ""
Local cItem			:= ""
Local cClVl			:= ""
Local cDescCta		:= ""
Local cDescCC		:= ""
Local cDescItem		:= ""
Local cDescClVl		:= ""
Local cMascara		:= ""

Local nSaldoAntD	:= 0
Local nSaldoAntC	:= 0 
Local nSldAnt		:= 0
Local nSaldoAtuD	:= 0
Local nSaldoAtuC	:= 0 
Local nSldAtu		:= 0
Local nSaldoDeb		:= 0 
Local nSaldoCrd		:= 0 
Local nMovimento	:= 0 
Local nTamItem		:= Len(CriaVar("CTD_ITEM"))
Local nTamClVl		:= Len(CriaVar("CTH_CLVL"))
Local nCont			:= 0 
Local nPos			:= 0
Local nDigitos		:= 0

If cAlias == "CTI"
	If cHeader == "CTT"		
		If !Empty(aSetOfBook[2])
			cMascara	:= aSetOfBook[2]
		EndIf
	EndIf
EndIf

// Verifica Filtragem por Segmento da Entidade
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		



If cAlias == "CTI"		//Se for Balancete C.C x Cta x Item
	If cHeader == "CTT"    		
	
		dbSelectArea("CTT")
		dbSetOrder(1) 
		MsSeek(xFilial()+cCCIni,.T.)
		While !Eof() .And. CTT->CTT_FILIAL == xFilial() .And. CTT->CTT_CUSTO <= cCCFim
		
			If CTT->CTT_CLASSE == "1"
				dbSkip()
				Loop
			EndIf
					
			cCusto	:= CTT->CTT_CUSTO
			cDescCC := &("CTT->CTT_DESC"+cMoeda)
				
			If Empty(cDescCC)// Caso nao preencher descricao da moeda selecionada
				cDescCC := CTT->CTT_DESC01
			Endif			
			
			dbSelectArea("CT1")
			dbSetOrder(1)
			MsSeek(xFilial()+cContaIni,.T.)
			
			While !Eof() .And. CT1->CT1_FILIAL == xFilial() .And. CT1->CT1_CONTA <= cContaFim
			
				If CT1->CT1_CLASSE == "1"
					dbSkip()
					Loop
				EndIf			
								
				cConta	:= CT1->CT1_CONTA				
				
				cDescCta := &("CT1->CT1_DESC"+cMoeda)
				
				If Empty(cDescCta)// Caso nao preencher descricao da moeda selecionada
					cDescCta := CT1->CT1_DESC01
				Endif
				
				//Caso faca filtragem por segmento de item,verifico se esta dentro 
				//da solicitacao feita pelo usuario. 
				If !Empty(cSegmento)
					If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
						If  !(Substr(cConta,nPos,nDigitos) $ (cFiltSegm) ) 
							dbSkip()
							Loop
						EndIf	
					Else
						If 	Substr(cConta,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
							Substr(cConta,nPos,nDigitos) > Alltrim(cSegFim)
							dbSkip()
							Loop
						EndIf	
					Endif
				EndIf		
			    				

				aSaldoAnt := SaldoCT3(	cConta,cCusto,dDataIni,cMoeda,cSaldos,,	lImpAntLP,dDataLP)
				aSaldoAtu := SaldoCT3(	cConta,cCusto,dDataFim,cMoeda,cSaldos,,	lImpAntLP,dDataLP)

				nSaldoAntD 	:= aSaldoAnt[7]
				nSaldoAntC 	:= aSaldoAnt[8]
				nSldAnt		:= nSaldoAntC - nSaldoAntD
	
				nSaldoAtuD 	:= aSaldoAtu[4]
				nSaldoAtuC 	:= aSaldoAtu[5]          
				nSldAtu		:= nSaldoAtuC - nSaldoAtuD
	
				nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
				nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
				
			    If nDivide > 1
					nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
					nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
				EndIf
			
				nMovimento	:= nSaldoCrd-nSaldoDeb

				If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
					(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
					dbSkip()
					Loop
				EndIf				
		
				dbSelectArea("cArqTmp")
				dbSetOrder(1)	
				If !MsSeek(cCusto+cConta+Space(nTamItem)+Space(nTamClVl))
					dbAppend()
					Replace CONTA 		With CT1->CT1_CONTA
					Replace DESCCTA		With cDescCta
 					Replace NORMAL    	With CT1->CT1_NORMAL
	 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
					Replace GRUPO		With CT1->CT1_GRUPO
					Replace CTARES      With CT1->CT1_RES
					Replace SUPERIOR    With CT1->CT1_CTASUP
					Replace CUSTO		With cCusto
					Replace CCRES		With CTT->CTT_RES
					Replace TIPOCC  	With CTT->CTT_CLASSE
					Replace DESCCC		With cDescCC
				Endif   

		
				If nDivide > 1
					For nCont := 1 To Len(aSaldoAnt)
						aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
					Next nCont
					For nCont := 1 To Len(aSaldoAtu)
						aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
					Next nCont	
				EndIf	
				
				dbSelectArea("cArqTmp")
				dbSetOrder(1)
				Replace SALDOANT With aSaldoAnt[6]
				Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
	
				Replace  SALDODEB With nSaldoDeb				// Saldo Debito
				Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
				If !lNImpMov
					Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
				Endif              
			
				If lItem				
					dbSelectArea("CTD")
					dbSetOrder(1)	//Codigo de Item
					MsSeek(xFilial()+cItemIni,.T.)
					While !Eof() .And. CTD->CTD_FILIAL == xFilial() .And. CTD->CTD_ITEM <= cItemFim
						
	 					If CTD->CTD_CLASSE == "1"
							dbSkip()
							Loop
						EndIf           
						
						cItem	:= CTD->CTD_ITEM								
						
						cDescItem := &("CTD->CTD_DESC"+cMoeda)
					
						If Empty(cDescItem)// Caso nao preencher descricao da moeda selecionada
							cDescItem := CTD->CTD_DESC01
						Endif								
						
						//Caso faca filtragem por segmento de item,verifico se esta dentro 
						//da solicitacao feita pelo usuario. 
						If !Empty(cSegmento)
							If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
								If  !(Substr(cConta,nPos,nDigitos) $ (cFiltSegm) ) 
									dbSkip()
									Loop
								EndIf	
							Else
								If 	Substr(cConta,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
									Substr(cConta,nPos,nDigitos) > Alltrim(cSegFim)
									dbSkip()
									Loop
								EndIf	
							Endif
						EndIf		
								
						aSaldoAnt := SaldoCT4(	cConta,cCusto,cItem,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
						aSaldoAtu := SaldoCT4(	cConta,cCusto,cItem,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)
	
						nSaldoAntD 	:= aSaldoAnt[7]
						nSaldoAntC 	:= aSaldoAnt[8]
						nSldAnt		:= nSaldoAntC - nSaldoAntD
		
						nSaldoAtuD 	:= aSaldoAtu[4]
						nSaldoAtuC 	:= aSaldoAtu[5]          
						nSldAtu		:= nSaldoAtuC - nSaldoAtuD
		
						nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
						nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
					
					    If nDivide > 1
							nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
							nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
						EndIf
				
						nMovimento	:= nSaldoCrd-nSaldoDeb
	
						If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
							(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
							dbSkip()
							Loop
						EndIf				
			
						dbSelectArea("cArqTmp")
						dbSetOrder(1)	
						If !MsSeek(cCusto+cConta+cItem)
							dbAppend()
							Replace CONTA 		With CT1->CT1_CONTA
							Replace DESCCTA		With cDescCta
		 					Replace NORMAL    	With CT1->CT1_NORMAL
			 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
							Replace GRUPO		With CT1->CT1_GRUPO
							Replace CTARES      With CT1->CT1_RES
							Replace SUPERIOR    With CT1->CT1_CTASUP
							Replace CUSTO		With cCusto
							Replace CCRES		With CTT->CTT_RES
							Replace TIPOCC  	With CTT->CTT_CLASSE
							Replace DESCCC		With cDescCC
							Replace ITEM		With cItem
							Replace DESCITEM	With cDescItem					
							Replace ITEMRES		With CTD->CTD_RES
						Endif   
					
						If nDivide > 1
							For nCont := 1 To Len(aSaldoAnt)
								aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
							Next nCont
							For nCont := 1 To Len(aSaldoAtu)
								aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
							Next nCont	
						EndIf	
						
						dbSelectArea("cArqTmp")
						dbSetOrder(1)
						Replace SALDOANT With aSaldoAnt[6]
						Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
		    	
						Replace  SALDODEB With nSaldoDeb				// Saldo Debito
						Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
						If !lNImpMov
							Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
						Endif              							  
							            
						If lClVl				
							dbSelectArea("CTH")
							dbSetOrder(1)	//Codigo da Cl.Valor
							MsSeek(xFilial()+cClVlIni,.T.)
							While !Eof() .And. CTH->CTH_FILIAL == xFilial() .And. CTH->CTH_CLVL <= cClVlFim
								
			 					If CTH->CTH_CLASSE == "1"
									dbSkip()
									Loop
								EndIf           
								
								cClVl	:= CTH->CTH_CLVL								
								
								cDescClVl := &("CTH->CTH_DESC"+cMoeda)
							
								If Empty(cDescClVl)// Caso nao preencher descricao da moeda selecionada
									cDescClVl := CTH->CTH_DESC01
								Endif							
								
								//Caso faca filtragem por segmento de item,verifico se esta dentro 
								//da solicitacao feita pelo usuario. 
								If !Empty(cSegmento)
									If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
										If  !(Substr(cConta,nPos,nDigitos) $ (cFiltSegm) ) 
											dbSkip()
											Loop
										EndIf	
									Else
										If 	Substr(cConta,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
											Substr(cConta,nPos,nDigitos) > Alltrim(cSegFim)
											dbSkip()
											Loop
										EndIf	
									Endif
								EndIf													
								
								aSaldoAnt := SaldoCTI(	cConta,cCusto,cItem,cClVl,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
								aSaldoAtu := SaldoCTI(	cConta,cCusto,cItem,cClVl,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)
			
								nSaldoAntD 	:= aSaldoAnt[7]
								nSaldoAntC 	:= aSaldoAnt[8]
								nSldAnt		:= nSaldoAntC - nSaldoAntD
				
								nSaldoAtuD 	:= aSaldoAtu[4]
								nSaldoAtuC 	:= aSaldoAtu[5]          
								nSldAtu		:= nSaldoAtuC - nSaldoAtuD
				
								nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
								nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
							
							    If nDivide > 1
									nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
									nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
								EndIf
						
								nMovimento	:= nSaldoCrd-nSaldoDeb
			
								If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
									(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
									dbSkip()
									Loop
								EndIf				
					
								dbSelectArea("cArqTmp")
								dbSetOrder(1)	
								If !MsSeek(cCusto+cConta+cItem+cClVl)
									dbAppend()
									Replace CONTA 		With CT1->CT1_CONTA
									Replace DESCCTA		With cDescCta
				 					Replace NORMAL    	With CT1->CT1_NORMAL
					 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
									Replace GRUPO		With CT1->CT1_GRUPO
									Replace CTARES      With CT1->CT1_RES
									Replace SUPERIOR    With CT1->CT1_CTASUP
									Replace CUSTO		With cCusto
									Replace CCRES		With CTT->CTT_RES
									Replace TIPOCC  	With CTT->CTT_CLASSE
									Replace DESCCC		With cDescCC
									Replace ITEM		With cItem									
									Replace DESCITEM	With cDescItem					
									Replace CLVL		With cClVl
									Replace DESCCLVL	With cDescClVl
									Replace CLVLRES		With CTH->CTH_RES
								Endif   
							
								If nDivide > 1
									For nCont := 1 To Len(aSaldoAnt)
										aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
									Next nCont
									For nCont := 1 To Len(aSaldoAtu)
										aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
									Next nCont	
								EndIf	
								
								dbSelectArea("cArqTmp")
								dbSetOrder(1)
								Replace SALDOANT With aSaldoAnt[6]
								Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
				    	
								Replace  SALDODEB With nSaldoDeb				// Saldo Debito
								Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
								If !lNImpMov
									Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
								Endif              								            
								dbSelectArea("CTH")	
								dbSkip()           
							End
						EndIf			
								
						dbSelectArea("CTD")	
						dbSkip()           
					End
				EndIf			
				
				//Classe de Valor / C.Custo / Conta				
				If lClVl              
					cItem	:= Space(nTamItem)
					dbSelectArea("CTH")
					dbSetOrder(1)	//Codigo da Cl.Valor
					MsSeek(xFilial()+cClVlIni,.T.)
					While !Eof() .And. CTH->CTH_FILIAL == xFilial() .And. CTH->CTH_CLVL <= cClVlFim
								
	 					If CTH->CTH_CLASSE == "1"
							dbSkip()
							Loop
						EndIf           
								
						cClVl	:= CTH->CTH_CLVL								
								
						cDescClVl := &("CTH->CTH_DESC"+cMoeda)
							
						If Empty(cDescClVl)// Caso nao preencher descricao da moeda selecionada
							cDescClVl := CTH->CTH_DESC01
						Endif								
						
						//Caso faca filtragem por segmento de item,verifico se esta dentro 
						//da solicitacao feita pelo usuario. 
						If !Empty(cSegmento)
							If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
								If  !(Substr(cConta,nPos,nDigitos) $ (cFiltSegm) ) 
									dbSkip()
									Loop
								EndIf	
							Else
								If 	Substr(cConta,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
									Substr(cConta,nPos,nDigitos) > Alltrim(cSegFim)
									dbSkip()
									Loop
								EndIf	
							Endif
						EndIf		
								
						aSaldoAnt := SaldoCTI(	cConta,cCusto,cItem,cClVl,dDataIni,cMoeda,cSaldos,,lImpAntLP,dDataLP)
						aSaldoAtu := SaldoCTI(	cConta,cCusto,cItem,cClVl,dDataFim,cMoeda,cSaldos,,lImpAntLP,dDataLP)
			
						nSaldoAntD 	:= aSaldoAnt[7]
						nSaldoAntC 	:= aSaldoAnt[8]
						nSldAnt		:= nSaldoAntC - nSaldoAntD
				
						nSaldoAtuD 	:= aSaldoAtu[4]
						nSaldoAtuC 	:= aSaldoAtu[5]          
						nSldAtu		:= nSaldoAtuC - nSaldoAtuD
				
						nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
						nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
							
					    If nDivide > 1
							nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
							nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
						EndIf
						
						nMovimento	:= nSaldoCrd-nSaldoDeb
			
						If (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
							(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
							dbSkip()
							Loop
						EndIf				
					
						dbSelectArea("cArqTmp")
						dbSetOrder(1)	
						If !MsSeek(cCusto+cConta+Space(nTamItem)+cClVl)
							dbAppend()
							Replace CONTA 		With CT1->CT1_CONTA
							Replace DESCCTA		With cDescCta
		 					Replace NORMAL    	With CT1->CT1_NORMAL
			 				Replace TIPOCONTA 	With CT1->CT1_CLASSE
							Replace GRUPO		With CT1->CT1_GRUPO
							Replace CTARES      With CT1->CT1_RES
							Replace SUPERIOR    With CT1->CT1_CTASUP
							Replace CUSTO		With cCusto
							Replace CCRES		With CTT->CTT_RES
							Replace TIPOCC  	With CTT->CTT_CLASSE
							Replace DESCCC		With cDescCC
							Replace CLVL		With cClVl
							Replace DESCCLVL	With cDescClVl           
							Replace CLVLRES		With CTH->CTH_RES
						Endif   
							
						If nDivide > 1
							For nCont := 1 To Len(aSaldoAnt)
								aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
							Next nCont
							For nCont := 1 To Len(aSaldoAtu)
								aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
							Next nCont	
						EndIf	
								
						dbSelectArea("cArqTmp")
						dbSetOrder(1)
						Replace SALDOANT With aSaldoAnt[6]
						Replace SALDOATU With aSaldoAtu[1]			// Saldo Atual
				    	
						Replace  SALDODEB With nSaldoDeb				// Saldo Debito
						Replace  SALDOCRD With nSaldoCrd				// Saldo Credito
						If !lNImpMov
							Replace MOVIMENTO With nSaldoCrd-nSaldoDeb
						Endif              								            						
						dbSelectArea("CTH")
						dbSkip()
					End
		        EndIf				
				dbSelectArea("CT1")
		 		dbSkip()		
			End																
			dbSelectArea("CTT")
			dbSkip() 
		End
    EndIf
EndIf

RestArea(aSaveArea)

Return()
					
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb4CtaSup ³Autor  ³ Simone Mie Sato       ³ Data ³ 07.10.04 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas de c.custo/conta/item/Cl.Valor    			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb4CtaSup(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias	= Alias a ser utilizado             	               		 ³±±
±±³          ³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb4CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)
		
Local aSaveArea	:= GetArea()				
Local cCadAlias	:= ""
Local cCodSup	:= ""     
Local cCodEnt	:= ""
Local cConta	:= ""
Local cDescCta	:= ""
Local cOutEnt	:= ""
Local cEntSup	:= ""
Local cDescEnt	:= ""
Local cSeek		:= ""
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0
Local nMovimento:= 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nsaldoAtuC:= 0
Local nRegTmp	:= 0
Local nMeter	:= 0
local cCpoSup	:= ""

dbSelectArea("cArqTmp")	
dbGoTop()  
If ValType(oMeter) == "O"
	nMeter	:= 0
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)
EndIf    

While!Eof()                                 
	If cAlias == "CTI"     
		If cHeader == "CTT"			
			//Somar somente o que for do CT3 => para nao duplicar os valores do CT4/CTI com CT3.			
			If !Empty(cArqTmp->ITEM) .Or. !Empty(cArqTmp->CLVL)
				dbSkip()
				Loop
			EndIf						
		EndIf
	EndIf                                            

	nSaldoAnt:= SALDOANT
	nSaldoAtu:= SALDOATU
	nSaldoDeb:= SALDODEB
	nSaldoCrd:= SALDOCRD   
	nMovimento:= MOVIMENTO

	nRegTmp := Recno()      
	
	If cAlias == 'CTI'      	   
		If cHeader == "CTT"		   
			cCadastro := "CTT"
			cEntid 	 := cArqTmp->CUSTO
			cCodRes	 := cArqTmp->CCRES
			cTipoEnt := cArqTmp->TIPOCC
			cDescEnt := cArqTmp->DESCCC			
			cCpoSup	 := "CTT_CCSUP"	   
		EndIf		
	EndIf
	


	DbSelectArea(cCadastro)
	cEntidG := cEntid
	dbSetOrder(1)
	MsSeek(xFilial(cCadastro)+cEntidG)
		
	While !Eof() .And. &(cCadastro + "->" + cCadastro + "_FILIAL") == xFilial()
		
        nReg := cArqTmp->(Recno())
        
		dbSelectArea("CT1")	
		dbSetOrder(1)      
		cContaSup := cArqTmp->CONTA
		MsSeek(xFilial("CT1")+ cContaSup)
		
		If cEntid = cEntidG
			cContaSup := CT1->CT1_CTASUP
			MsSeek(xFilial("CT1")+ cContaSup)
		Endif
		
		While !Eof() .And. CT1->CT1_FILIAL == xFilial()
	
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif
	
			cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC"+cMoeda)
			If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
				cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC01")
			Endif
			cCodRes  := &(cCadastro + "->" + cCadastro + "_RES")
			cTipoEnt := &(cCadastro + "->" + cCadastro + "_CLASSE")
	
			dbSelectArea("cArqTmp")
			dbSetOrder(1)      
			If ! MsSeek(cEntidG+cContaSup)
				dbAppend()
				Replace CONTA		With cContaSup	
				Replace DESCCTA 	With cDesc
				Replace NORMAL   	With CT1->CT1_NORMAL
				Replace TIPOCONTA	With CT1->CT1_CLASSE
				Replace GRUPO		With CT1->CT1_GRUPO
				Replace CTARES		With CT1->CT1_RES
				Replace SUPERIOR	With CT1->CT1_CTASUP

				If cAlias == 'CTI'
					If cHeader == "CTT"					
						Replace CUSTO With cEntidG		 
						Replace CCRES With cCodRes
						Replace TIPOCC With cTipoEnt
						Replace DESCCC With cDescEnt
				        If !Empty(cArqTmp->ITEM)
							dbSelectArea("CTD")        
							dbSetOrder(1)
							If MsSeek(xFilial()+cArqTmp->ITEM)
								Replace ITEM With cArqTmp->ITEM
							    Replace ITEMRES With CTD->CTD_RES
							    If cMoeda == '01'
					    			Replace DESCITEM With CTD->CTD_DESC01
					    		Else 
					    			If !Empty(&("CTD->CTD_DESC"+cMoeda))
						    			Replace DESCITEM With &("CTD->CTD_DESC"+cMoeda)
						    		Else
						    			Replace DESCITEM With CTD->CTD_DESC01					    			
					    		    EndIf
					    		EndIf
    	    				EndIf
  						EndIf				    
				        If !Empty(cArqTmp->CLVL)
							dbSelectArea("CTH")        
							dbSetOrder(1)
							If MsSeek(xFilial()+cArqTmp->CLVL)
								Replace CLVL With cArqTmp->CLVL
							    Replace CLVLRES With CTH->CTH_RES
							    If cMoeda == '01'
					    			Replace DESCCLVL With CTH->CTH_DESC01
					    		Else 
					    			If !Empty(&("CTH->CTH_DESC"+cMoeda))
						    			Replace DESCCLVL With &("CTH->CTH_DESC"+cMoeda)
						    		Else
						    			Replace DESCCLVL With CTH->CTH_DESC01					    			
					    		    EndIf
					    		EndIf
    	    				EndIf
  						EndIf				    
					 EndIf
				EndIf
			EndIf    
			dbSelectArea("cArqTmp")
			Replace	 SALDOANT With SALDOANT + nSaldoAnt
			Replace  SALDOATU With SALDOATU + nSaldoAtu
			Replace  SALDODEB With SALDODEB + nSaldoDeb
			Replace  SALDOCRD With SALDOCRD + nSaldoCrd
			If !lNImpMov
				Replace MOVIMENTO With MOVIMENTO + nMovimento
			Endif
	   		
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP) //.And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf
	
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(cContaSup) .And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
			EndIf		
			MsSeek(xFilial("CT1")+ cContaSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nReg)
		DbSelectArea(cCadastro)
		cEntidG := &cCpoSup
		If Empty(cEntidG)		// Ultimo Nivel gerencial
			Exit
		EndIf
		MsSeek(xFilial(cCadastro)+cEntidG)
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"	
	   		oMeter:Set(nMeter)					
	  	EndIf
  	EndIf
EndDo

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT3Bln1EntºAutor  ³Simone Mie Sato     º Data ³  04/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos de  uma    º±±
±±º          ³Entidade filtrada pela conta.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Balancete de 1 entidade filtrada por conta.                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct3Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,;
			cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
			lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)


Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT3_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local nTamRecDes	:= Len(Alltrim(cRecDesp))
Local nCont			:= 0
Local cQryFil	:= ""
Local cTmpCT3Fil
Local lCTTEXDTFIM := CtbExDtFim("CTT")

DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryFil := " CT3_FILIAL " + GetRngFil( aSelFil, "CT3", .T., @cTmpCT3Fil )
aAdd(aTmpFil, cTmpCT3Fil)

cQuery := " SELECT CTT_CUSTO CUSTO, CTT_RES CCRES,  CTT_DESC"+cMoeda+" DESCCC,  CTT_DESC01 DESCCC01, CTT_CLASSE TIPOCC,  	"
If lCTTEXDTFIM 
	cQuery += "     CTT_DTEXSF CTTDTEXSF, "
EndIf
cQuery += " 	CTT_CCSUP CCSUP, "

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		

cQuery += " 	(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
cQuery += " 			WHERE "+ cQryFil
cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "

If !lImpAntLP .And. lRecDesp0                                       
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 			AND ( (CT3_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CT3_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CT3_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CT3_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTDB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "	
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf
cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
cQuery += " 			WHERE   " + cQryFil
cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "

If !lImpAntLP .And. lRecDesp0                                       
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 			AND ( (CT3_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CT3_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CT3_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CT3_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOANTCR, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "	
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf
cQuery += " 		(SELECT SUM(CT3_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
cQuery += " 			WHERE   " + cQryFil
cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA      = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD     = '"+cSaldos+"' "
cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDODEB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "	
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 
EndIf
cQuery += " 		(SELECT SUM(CT3_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
cQuery += " 			WHERE   " + cQryFil
cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 			AND CT3.D_E_L_E_T_ = '') SALDOCRD "
If lImpAntLP
	cQuery += " 		, (SELECT SUM(CT3_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "	
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += "				AND CT3_LP = 'Z' AND ((CT3_DTLP <> ' ' AND CT3_DTLP >= '"+DTOS(dDataLP)+"') OR (CT3_DTLP = '' AND CT3_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD " 
EndIf

cQuery += " 	FROM "+RetSqlName("CTT")+" ARQ "
cQuery += " 	WHERE ARQ.CTT_FILIAL = '"+xFilial("CTT")+"' "
cQuery += " 	AND ARQ.CTT_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ.CTT_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CTT_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CENTRO DE CUSTO DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
    
If !lVlrZerado .And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += " 	AND ((SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CT3_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CT3_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT3")+" CT3 "
	cQuery += " 			WHERE   " + cQryFil
	cQuery += " 			AND CT3_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND ARQ.CTT_CUSTO	= CT3_CUSTO "
	cQuery += " 			AND CT3_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT3_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT3_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT3.D_E_L_E_T_ = '') <> 0) "		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])
	
If lCTTEXDTFIM
	TCSetField("TRBTMP","CTTDTEXSF","D",8,0)
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT4Bln1EntºAutor  ³Simone Mie Sato     º Data ³  04/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos de  uma    º±±
±±º          ³Entidade filtrada pela conta.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Balancete de 1 entidade filtrada por conta.                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct4Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
			cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
			lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)


Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT4_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local nTamRecDes	:= Len(Alltrim(cRecDesp))
Local nCont			:= 0
Local cQryFil	:= ""
Local cTmpCT4Fil
Local lCTDEXDTFIM := CtbExDtFim("CTD")

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}
DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CT4_FILIAL " + GetRngFil( aSelFil, "CT4", .T., @cTmpCT4Fil )
	aAdd(aTmpFil, cTmpCT4Fil)
Endif

cQuery := " SELECT CTD_ITEM ITEM, CTD_RES ITRES,  CTD_DESC"+cMoeda+" DESCITEM,  CTD_DESC01 DESCIT01, CTD_CLASSE TIPOITEM,  	"
If lCTDEXDTFIM 
	cQuery += "     CTD_DTEXSF CTDDTEXSF, "
EndIf
cQuery += " 	CTD_ITSUP ITSUP, "

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		

cQuery += " 	(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
If !lImpAntLP .And. lRecDesp0                                       	
	For nCont	:= 1 to nTamRecDes                                  
		If nCont == 1
			cQuery += "	 			AND ( (CT4_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CT4_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CT4_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CT4_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf
cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTDB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "	
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf
cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ.CTD_ITEM = CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
If !lImpAntLP .And. lRecDesp0                                       
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 			AND ( (CT4_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CT4_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CT4_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CT4_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf
cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOANTCR, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "	
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf
cQuery += " 		(SELECT SUM(CT4_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA      = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD     = '"+cSaldos+"' "
cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDODEB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "	
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 
EndIf
cQuery += " 		(SELECT SUM(CT4_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CT4.D_E_L_E_T_ = '') SALDOCRD "
If lImpAntLP
	cQuery += " 		, (SELECT SUM(CT4_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "	
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += "				AND CT4_LP = 'Z' AND ((CT4_DTLP <> ' ' AND CT4_DTLP >= '"+DTOS(dDataLP)+"') OR (CT4_DTLP = '' AND CT4_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD " 
EndIf
cQuery += " 	FROM "+RetSqlName("CTD")+" ARQ "
cQuery += " 	WHERE ARQ.CTD_FILIAL = '"+xFilial("CTD")+"' "
cQuery += " 	AND ARQ.CTD_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 	AND ARQ.CTD_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CTD_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CENTRO DE CUSTO DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
    
If !lVlrZerado  .And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += " 	AND ((SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CT4_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CT4_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CT4_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT4")+" CT4 "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CT4_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTD_ITEM	= CT4_ITEM "
	cQuery += " 			AND CT4_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT4_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CT4_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CT4_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "	
	cQuery += " 			AND CT4.D_E_L_E_T_ = '') <> 0) "		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

If lCTDEXDTFIM
	TCSetField("TRBTMP","CTDDTEXSF","D",8,0)
EndIf

RestArea(aAreaQry)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTIBln1EntºAutor  ³Simone Mie Sato     º Data ³  04/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos de  uma    º±±
±±º          ³Entidade filtrada pela conta.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Balancete de 1 entidade filtrada por conta.                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTIBln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,;
			cItemFim,cClVlIni,cClVlFim,	cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,;
			lImpAntLP,dDataLP,cFilUsu,lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil,aTmpFil)


Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CTI_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local nTamRecDes	:= Len(Alltrim(cRecDesp))
Local nCont			:= 0
Local cQryFil	:= ""
Local cTmpCTIFil
Local lCTHEXDTFIM := CtbExDtFim("CTH")

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}
DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CTI_FILIAL " + GetRngFil( aSelFil, "CTI", .T., @cTmpCTIFil )
	aAdd(aTmpFil, cTmpCTIFil)
Endif

cQuery := " SELECT CTH_CLVL CLVL, CTH_RES CLVLRES,  CTH_DESC"+cMoeda+" DESCCLVL,  CTH_DESC01 DESCCV01, CTH_CLASSE TIPOCLVL,	"
If lCTHEXDTFIM 
	cQuery += "     CTH_DTEXSF CTHDTEXSF, "
EndIf
cQuery += " 	CTH_CLSUP CLSUP, "

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		

cQuery += " 	(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
If !lImpAntLP .And. lRecDesp0                                       
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 			AND ( (CTI_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CTI_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CTI_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CTI_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf
cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTDB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "	
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' " 
If !lImpAntLP .And. lRecDesp0                                       
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 			AND ( (CTI_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"				
		Else
			cQuery += "	 			AND  (CTI_CONTA NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"						
		EndIf
	Next	                                                                                
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		cQuery += " (CTI_CONTA LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "						
	Next	                                                                        
	cQuery += " CTI_DATA > '" +DTOS(dDtZeraRD)+"') "        	
	cQuery += " ) "	
EndIf	
cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTCR, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "	
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "	
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf
cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA      = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD     = '"+cSaldos+"' "
cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' " 
cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDODEB, "
If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "	
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, " 
EndIf
cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' " 
cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOCRD "
If lImpAntLP
	cQuery += " 		, (SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "	
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "	
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD " 
EndIf
cQuery += " 	FROM "+RetSqlName("CTH")+" ARQ "
cQuery += " 	WHERE ARQ.CTH_FILIAL = '"+xFilial("CTH")+"' "
cQuery += " 	AND ARQ.CTH_CLVL BETWEEN '"+cClVlIni+"' AND '"+cClVlFim+"' "
cQuery += " 	AND ARQ.CTH_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CTH_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CLASSE DE VALOR DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
    
If !lVlrZerado  .And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += " 	AND ((SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "	
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "	
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE  " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cSaldos+"' "
	cQuery += " 			AND CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
	cQuery += " 			AND CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
	cQuery += " 			AND CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "	
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0) "		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])

If lCTHEXDTFIM
	TCSetField("TRBTMP","CTHDTEXSF","D",8,0)
EndIf

RestArea(aAreaQry)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtbSo1Ent ³ Autor ³ Simone Mie Sato       ³ Data ³ 14.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temp.p/ Balancete de 1 Entid. filtrada por Cta³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	  = Controle da regua                             ³±±
±±³          ³ oText 	  = Controle da regua                             ³±±
±±³          ³ oDlg  	  = Janela                                        ³±±
±±³          ³ lEnd  	  = Controle da regua -> finalizar                ³±±
±±³          ³ dDataIni   = Data Inicial de processamento                 ³±±
±±³          ³ dDataFinal = Data Final de processamento                   ³±±
±±³          ³ cEntidIni  = Codigo Entidade Inicial                       ³±±
±±³          ³ cEndtidFim = Codigo Entidade Final                         ³±±
±±³          ³ cMoeda     = Moeda		                                  ³±±
±±³          ³ cSaldos    = Tipos de Saldo a serem processados            ³±±
±±³          ³ aSetOfBook = Matriz de configuracao de livros              ³±±
±±³          ³ cSegmento  = Indica qual o segmento será filtrado          ³±±
±±³          ³ cSegIni    = Conteudo inicial do segmento                  ³±±
±±³          ³ cSegFim    = Conteudo Final do segmento                    ³±±
±±³          ³ cFiltSegm  = Indica se filtrara ou nao segmento            ³±±
±±³          ³ lNImpMov   = Indica se imprime ou nao a coluna movimento   ³±±
±±³          ³ cAlias     = Alias para regua       	                      ³±±
±±³          ³ cIdent     = Identificador do arquivo a ser processado     ³±±
±±³          ³ lCusto     = Considera Centro de Custo?                    ³±±
±±³          ³ lItem      = Considera Item Contabil?                      ³±±
±±³          ³ lCLVL      = Considera Classe de Valor?                    ³±±
±±³          ³ lAtSldBase = Indica se deve chamar rot atual. saldo basico ³±±
±±³          ³ lAtSldCmp  = Indica se deve chamar rot atua. saldo composto³±±
±±³          ³ nInicio    = Moeda Inicial (p/ atualizar saldo)            ³±±
±±³          ³ nFinal     = Moeda Final (p/ atualizar saldo)              ³±±
±±³          ³ cFilde     = Filial inicial (p/ atualizar saldo)           ³±±
±±³          ³ cFilAte    = Filial final (p/atualizar saldo)              ³±±
±±³          ³ lImpAntLP  = Imprime lancamentos Lucros e Perdas?          ³±±
±±³          ³ dDataLP    = Data ultimo Lucros e Perdas                   ³±±
±±³          ³ nDivide    = Divide valores (100,1000,1000000)             ³±±
±±³          ³ lVlrZerado = Grava ou nao valores zerados no arq temporario³±±
±±³          ³ cSegmentoG = Filtra por Segmento	(CC/Item ou ClVl)         ³±±
±±³          ³ cSegIniG = Segmento Inicial		                          ³±±
±±³          ³ cSegFimG = Segmento Final  		                          ³±±
±±³          ³ cFiltSegmG = Segmento Contido em  	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbSo1Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,;
					cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cEntidIni,;
					cEntidFim,cMoeda,cSaldos,aSetOfBook,;
					nTamDesc,cSegmento,	cSegIni,cSegFim,cFiltSegm,lNImpMov,cAlias,;
					lCusto,lItem,lClVl,lAtSldBase,nInicio,nFinal,cFilDe,cFilate,;
					lImpAntLP,dDataLP,nDivide,lVlrZerado,cSegmentoG,;
					cSegIniG,cSegFimG,cFiltSegmG,cFilUSU,;
					lRecDesp0,cRecDesp,dDtZeraRD)     

Local aSaveArea := GetArea()
Local aSldRecDes	:= {}

Local cEntid
Local cDesc
Local cMascara  := aSetOfBook[2] //VERIFICAR
Local cCodEnt	:= ""
Local cCodRes	:= ""
Local cCodEntRes:= ""              
Local cTipoEnt	:= ""                  
Local cCodTpEnt := ""
Local cDescEnt	:= ""
Local cFilCT1	:= ""
Local cFilEntd	:= ""
Local cCondCT1	:= ""     
Local cCondFil	:= ""
Local cCondEnt	:= ""                        
Local cCadAlias	:= ""
Local cOrderBy	:= ""
Local cSelect	:= ""          
Local cContaEnt	:= ""                           
Local cChave	:= ""
Local cSuperior := ""
Local cCadastro := ""
Local cEstour	:= ""
Local cCampUSU	:= ""
Local cEntSup	:= ""
Local cCodEntSup:= ""

local nSaldoAnt := 0
Local nSaldoDeb := 0
Local nSaldoCrd := 0
Local nSaldoAtu := 0
Local nSaldoAntD:= 0
Local nSaldoAntC:= 0
Local nSaldoAtuD:= 0
Local nSaldoAtuC:= 0
Local nSldAnt	:= 0
Local nSldAtu	:= 0
Local nPos		:= 0
Local nDigitos	:= 0
Local nRegTmp   := 0
Local nMovimento:= 0 
Local nOrder1	:= 0                                  
Local nOrder2	:= 0
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM")) 
Local nTamCta	:= Len(CriaVar("CT1_CONTA"))
Local nMin		:= 0	
Local nMax		:= 0
Local nPosG		:= 0
Local nDigitosG	:= 0
Local nMeter	:= 0
Local nStruLen	:= 0
Local nStr		:= 1     
Local nSldRDAtuD	:=	0
Local nSldRDAtuC	:=	0
Local nSldAtuRD		:=	0
Local nCont		:= 0 

Local bCond1	:= {||.F.}
Local bCond2	:= {||.F.}

Local lEstour	:= Iif(CT1->(FieldPos("CT1_ESTOUR")) <> 0,.T.,.F.)  

Local oProcess

lVlrZerado	:= Iif(lVlrZerado == Nil,.T.,lVlrZerado)
nDivide 	:= Iif(nDivide == Nil,1,nDivide)

DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")



// Verifica Filtragem por Segmento 
If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cMascara)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascara 
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf		

//Chama rotina para refazer os saldos basicos.Foi criado outra rotina porque 
//nao tenho data inicial nem data final para passar como parametro.
If !lAtSldBase
	Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cSaldos,,lAtSldBase)
EndIf	
	  
If cAlias == 'CT3'
	nOrder1 	:= 2
   	nOrder2		:= 4
	bCond1		:= {||(CTT->CTT_FILIAL == xFilial() .And.	CTT->CTT_CUSTO >= cEntidIni .And.CTT->CTT_CUSTO <= cEntidFim .And. CTT_CLASSE != '1')}
	bCond2		:= {||(CT3->CT3_CUSTO <= cEntidFim)}
	cCadAlias	:= "CTT"                             
	cCodEnt		:= "CUSTO"                                                        
	cCodEntRes	:= "CCRES"
	cCodTpEnt	:= "TIPOCC"
	cDescEntid	:= "DESCCC"
	cCodEntSup	:= "CCSUP"
Elseif cAlias == 'CT4'                                                                
	nOrder1 	:= 2
    nOrder2		:= 4                                                             
	bCond1		:= {||(CTD->CTD_FILIAL == xFilial() .And.	CTD->CTD_ITEM >= cEntidIni .And.CTD->CTD_ITEM <= cEntidFim .And. CTD_CLASSE != '1')}
	bCond2		:= {||(CT4->CT4_ITEM <= cEntidFim )}
	cCadAlias	:= "CTD"                             
	cCodEnt		:= "ITEM" 
	cCodEntRes	:= "ITEMRES"
	cCodTpEnt	:= "TIPOITEM"
	cDescEntid	:= "DESCITEM"	
	cCodEntSup	:= "ITSUP"
ElseIf cAlias == 'CTI'
	nOrder1 	:= 2      
	nOrder2		:= 4
	bCond1		:= {||(CTH->CTH_FILIAL == xFilial() .And.	CTH->CTH_CLVL >= cEntidIni .And.CTH->CTH_CLVL <= cEntidFim .And. CTH_CLASSE != '1')}
	bCond2		:= {||(CTI->CTI_CLVL <= cEntidFim)}	
	cCadAlias	:= "CTH"                             
	cCodEnt		:= "CLVL"   
	cCodEntRes	:= "CLVLRES"
	cCodTpEnt	:= "TIPOCLVL"
	cDescEntid	:= "DESCCLVL"	
	cCodEntSup	:= "CLSUP"
Endif

dbSelectArea(cCadAlias)
dbSetOrder(nOrder1)

// Posiciona no primeiro item analitico 
MsSeek(xFilial()+"2"+cEntidIni,.T.)
If ValType(oMeter) == "O"
	nMeter	:= 0
	oMeter:SetTotal((cCadAlias)->(RecCount())+CT1->(RecCount()))
EndIf 
If ValType(oMeter) == "O"
	oMeter:Set(0)
EndIf
While !Eof() .And. Eval(bCond1)
	                                                            
	// Grava entidade analitica
	cEntid 	 := &(cCadAlias+"->"+cCadAlias+"_"+cCodEnt)
	cCodRes  := &(cCadAlias+"->"+cCadAlias+"_RES")	
	cTipoEnt := &(cCadAlias+"->"+cCadAlias+"_CLASSE")	                              
	cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC"+cMoeda)	                      
	cEntSup	 :=  &(cCadAlias+"->"+cCadAlias+"_"+cCodEntSup)
	If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
		cDescEnt := &(cCadAlias+"->"+cCadAlias+"_DESC01")
	Endif
        
	// Caso tenha escolhido algum Set Of Book, verifico se a classe de valor pertence a esse set.
	If !Empty(aSetOfBook[1])
		If !(aSetOfBook[1] $ &(cCadAlias+"->"+cCadAlias+"_BOOK"))
			dbSkip()
			Loop
		EndIf
	EndIf		           

	//Caso faca filtragem por segmento da entidade gerencial,verifico se esta dentro 
	//da solicitacao feita pelo usuario. 
	If !Empty(cSegmento)
		If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
			If  !(Substr(cEntid,nPos,nDigitos) $ (cFiltSegm) ) 
				dbSkip()
				Loop	
			EndIf	
		Else
			If 	Substr(cEntid,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
				Substr(cEntid,nPos,nDigitos) > Alltrim(cSegFim)
				dbSkip()
				Loop
			EndIf	
		Endif
	EndIf
	
	dbSelectArea("CT1")
	dbSetOrder(1)
	MsSeek(xFilial() + cContaIni,.T.)
	
	While !Eof() .And. CT1_CONTA <= cContaFim
	
		If CT1->CT1_CLASSE == "1"
			dbSkip()
			Loop
		EndIf		                      
		
		//Caso faca filtragem por segmento de conta,verifico se esta dentro 
		//da solicitacao feita pelo usuario. 
		If !Empty(cSegmento)
			If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
				If  !(Substr(cEntid,nPos,nDigitos) $ (cFiltSegm) ) 
					dbSkip()
					Loop	
				EndIf	
			Else
				If 	Substr(cEntid,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
					Substr(cEntid,nPos,nDigitos) > Alltrim(cSegFim)
					dbSkip()
					Loop
				EndIf	
			Endif
		EndIf		
	
		//Calculo dos saldos
		If cAlias == 'CT3'
			aSaldoAnt := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataIni,cMoeda,cSaldos,,;
									lImpAntLP,dDataLP)
			aSaldoAtu := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDataFim,cMoeda,cSaldos,,;
									lImpAntLP,dDataLP)
		ElseIf cAlias == 'CT4'	   
			aSaldoAnt	 := SaldTotCT4(cEntid,cEntid,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
			aSaldoAtu	 := SaldtotCT4(cEntid,cEntid,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
		ElseIf cAlias == 'CTI'		
			aSaldoAnt := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataIni,cMoeda,cSaldos)
			aSaldoAtu := SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDataFim,cMoeda,cSaldos)
		Endif

		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
		nSldAnt		:= nSaldoAntC - nSaldoAntD
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5]          
		nSldAtu		:= nSaldoAtuC - nSaldoAtuD
		nSaldoDeb  	:= nSaldoAtuD - nSaldoAntD
		nSaldoCrd  	:= nSaldoAtuC - nSaldoAntC     
	    If nDivide > 1
			nSaldoDeb	:= Round(NoRound((nSaldoDeb/nDivide),3),2)		
			nSaldoCrd	:= Round(NoRound((nSaldoCrd/nDivide),3),2)
		EndIf     
		
			    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
		If lRecDesp0 .And. Subs(CT1->CT1_CONTA,1,1) $ cRecDesp		
			If cAlias == 'CT3'
				aSldRecDes := SaldoCT3(	CT1->CT1_CONTA,cEntid,dDtZeraRD,cMoeda,cSaldos,,.F.)
			ElseIf cAlias == 'CT4'
				aSldRecDes	:= SaldTotCT4(cEntid,cEntid,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDtZeraRD,cMoeda,cSaldos)			
			ElseIf cAlias == 'CTI'
				aSldRecDes	:=  SaldTotCTI(cEntid,cEntid,cItemIni,cItemFim,cCCIni,cCCFim,;
							CT1->CT1_CONTA,CT1->CT1_CONTA,dDtZeraRD,cMoeda,cSaldos)			
			EndIf

			nSldRDAtuD	:=	aSldRecDes[4] 
			nSldRDAtuC	:=	aSldRecDes[5]
			nSldAtuRD	:=  nSldRDAtuC - nSldRDAtuD			
                                                
			aSaldoAtu[1] -= nSldAtuRD
			aSaldoAtu[4] -=	nSldRDAtuD
			aSaldoAtu[5] -=	nSldRDAtuC 	
			aSaldoAnt[6] -= nSldAtuRD
			aSaldoAnt[7] -=	nSldRDAtuD
			aSaldoAnt[8] -=	nSldRdAtuC			
		EndIf                        
					
		nMovimento	:= nSaldoCrd-nSaldoDeb

		If !lVlrZerado .And. (nMovimento = 0 .And. nSldAnt = 0 .And. nSldAtu = 0) .And. ;
			(nSaldoDeb = 0 .And. nSaldoCrd = 0) 
			dbSkip()
			Loop
		EndIf	
		
		dbSelectArea("cArqTmp")
		dbSetOrder(1)	
		If !MsSeek(cEntid)
			dbAppend()
			If cAlias == 'CT3'
				Replace CUSTO	With cEntid			
				Replace CCRES	With cCodRes
				Replace TIPOCC  With cTipoEnt
				Replace DESCCC	With cDescEnt
				Replace CCSUP	With cEntsup
			ElseIf cAlias == 'CT4'
				Replace ITEM 	 With cEntid
				Replace ITEMRES  With cCodRes 
				Replace TIPOITEM With cTipoEnt
				Replace DESCITEM With cDescEnt 
				Replace ITSUP	 With cEntSup
			ElseIf cAlias == 'CTI'
				Replace CLVL 	 With cEntid			
				Replace CLVLRES  With cCodRes
				Replace TIPOCLVL With cTipoEnt
				Replace DESCCLVL With cDescEnt  
				Replace CLSUP	 With cEntSup
			Endif           
		Endif               
		
		If nDivide > 1
			For nCont := 1 To Len(aSaldoAnt)
				aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
			Next nCont
			For nCont := 1 To Len(aSaldoAtu)
				aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
			Next nCont	
		EndIf	
				
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		Replace SALDOANT With SALDOANT+aSaldoAnt[6]
		Replace SALDOATU With SALDOATU+aSaldoAtu[1]			// Saldo Atual
		Replace  SALDODEB With SALDODEB+nSaldoDeb				// Saldo Debito
		Replace  SALDOCRD With SALDOCRD+nSaldoCrd				// Saldo Credito
		If !lNImpMov
			Replace MOVIMENTO With MOVIMENTO+(nSaldoCrd-nSaldoDeb)
		Endif
		dbSelectArea("CT1")
		dbSkip()
		nMeter++
		If nMeter%1000 = 0
			If ValType(oMeter) == "O"			
			   	oMeter:Set(nMeter)					
			 EndIf
		 EndIf
	Enddo
	
	dbSelectArea(cCadAlias)
    dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"    	
	   		oMeter:Set(nMeter)					    	
	  	EndIf
  	EndIf
EndDo

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTICmp4EntºAutor  ³Simone Mie Sato     º Data ³  26/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem o saldo/movimento das 4 entidades 					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTICmp4Ent(dDataIni,dDataFim,cContaIni,cContafim,cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,;
					cMoeda,cTpSald,aSetOfBook,lImpAntLP,dDataLP,cTpVlr,aMeses,cString,cFilUSU)

Local aSaveArea	:= GetArea()
Local aTamVlr	:= TAMSX3("CTI_DEBITO")
Local aStrSTRU	:= {}

Local cQuery	:= ""
Local cCampUSU	:= ""

Local nColunas	:= 0
Local nStr		:= 1 
Local nStruLen	:= 0

cQuery := " SELECT DISTINCT CTI_CONTA CONTA, CTI_CUSTO CUSTO, CTI_ITEM ITEM, CTI_CLVL CLVL,   	"

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := (cString)->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////

For nColunas := 1 to Len(aMeses)
	cQuery += " 	(SELECT SUM(CTI_CREDIT) - SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	cQuery += " 			WHERE CTI.CTI_FILIAL = '"+xFilial("CTI")+"' "
	cQuery += " 			AND ARQ.CTI_CONTA	= CTI.CTI_CONTA "
	cQuery += " 			AND ARQ.CTI_CUSTO	= CTI.CTI_CUSTO "
	cQuery += " 			AND ARQ.CTI_ITEM 	= CTI.CTI_ITEM "	
	cQuery += " 			AND ARQ.CTI_CLVL 	= CTI.CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	If cTpVlr == "S"			// SE FOR ACUMULADO, A PRIMEIRA COLUNA TERA O SALDO ATE O FINAL DO PERIODO
		cQuery += " 			AND CTI_DATA <= '"+DTOS(aMeses[nColunas][3])+"' "
	Else						/// AS DEMAIS COLUNAS SEMPRE SOMAM O MOVIMENTO NO PERIODO. (CALCULO NO RELATORIO)
		cQuery += " 			AND CTI_DATA BETWEEN '"+DTOS(aMeses[nColunas][2])+"' AND '"+DTOS(aMeses[nColunas][3])+"' "
	Endif
	If lImpAntLP .and. dDataLP >= aMeses[nColunas][2]
		cQuery += " AND CTI_LP <> 'Z' "
	Endif
	cQuery += " 			AND CTI.D_E_L_E_T_ = ' ') COLUNA"+Str(nColunas,Iif(nColunas>9,2,1))+" "
	
	If nColunas <> Len(aMeses)
		cQuery += ", "
	EndIf		
Next	
	
cQuery += " 	FROM "+RetSqlName("CTI")+" ARQ "
cQuery += " 	WHERE ARQ.CTI_FILIAL = '"+xFilial("CTI")+"' "
cQuery += " 	AND ARQ.CTI_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CTI_CUSTO BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' "
cQuery += " 	AND ARQ.CTI_ITEM BETWEEN '"+cItemIni+"' AND '"+cItemFim+"' "
cQuery += " 	AND ARQ.CTI_CLVL BETWEEN '"+cClvlIni+"' AND '"+cClvlFim+"' "
cQuery += " 	AND ARQ.CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 	AND ARQ.CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 	AND ARQ.D_E_L_E_T_ = ' ' "  
cQuery += " 	AND ( "
For nColunas := 1 to Len(aMeses)
	cQuery += "	(SELECT ROUND(SUM(CTI_CREDIT),2) - ROUND(SUM(CTI_DEBITO),2) "
	cQuery += " FROM "+RetSqlName("CTI")+" CTI "
	cQuery += " WHERE CTI.CTI_FILIAL	= '"+xFilial("CTI")+"' "
	cQuery += " AND ARQ.CTI_CONTA	= CTI.CTI_CONTA "
	cQuery += " AND ARQ.CTI_CUSTO	= CTI.CTI_CUSTO "
	cQuery += " AND ARQ.CTI_ITEM 	= CTI.CTI_ITEM "
	cQuery += " AND ARQ.CTI_CLVL    = CTI.CTI_CLVL "		                                         		
	cQuery += " AND ARQ.CTI_MOEDA 	= CTI.CTI_MOEDA "
	cQuery += " AND ARQ.CTI_TPSALD	 = CTI.CTI_TPSALD "
	If cTpVlr == "S"
		cQuery += " AND CTI_DATA <= '"+DTOS(aMeses[nColunas][3])+"' "			
	Else
		cQuery += " AND CTI_DATA BETWEEN '"+DTOS(aMeses[nColunas][2])+"' AND '"+DTOS(aMeses[nColunas][3])+"' "
	EndIf
	If lImpAntLP .and. dDataLP >= aMeses[nColunas][2]
		cQuery += " AND CTI_LP <> 'Z' "
	Endif
	cQuery += " 	AND CTI.D_E_L_E_T_ = ' ') <> 0 "
	If nColunas <> Len(aMeses)
		cQuery += " 	OR "
	EndIf
Next
cQuery += " ) "

cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif	

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

For nColunas := 1 to Len(aMeses)
	TcSetField("TRBTMP","COLUNA"+Str(nColunas,Iif(nColunas>9,2,1)),"N",aTamVlr[1],aTamVlr[2])
Next                                                                                           


RestArea(aSaveArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTCmp4Ent ºAutor  ³Simone Mie Sato     º Data ³  29/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem o saldo/movimento das 4 entidades - CODEBASE          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtCmp4Ent(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cContaIni,cContafim,cCCIni,cCCFim,cItemIni,cItemFim,cClVlIni,cClVlFim,;
					cMoeda,cSaldos,aSetOfBook,lImpAntLP,dDataLP,cTpVlr,aMeses,cString,cFilUSU,lAtSlBase,c1aEnt,c2aEnt,c3aEnt,c4aEnt,nDivide)			

Local aSaveArea	:= GetArea()
Local aCampos	:= {}
Local aTamConta	:= TAMSX3("CTI_CONTA")
Local aTamCC    := TAMSX3("CTI_CUSTO")
Local aTamItem  := TAMSX3("CTI_ITEM")
Local aTamClVl  := TAMSX3("CTI_CLVL")
Local aSaldoAnt	:= {}
Local aSaldoAtu	:= {}

Local cFiltro	:= ""
Local cArqTrb	:= ""
Local cIndice	:= ""
Local cChave	:= ""
Local cChave1	:= 	c1aEnt+"+"+c2aEnt+"+"+c3aEnt+"+"+c4aEnt	
Local cConta	:= ""
Local cCusto	:= ""
Local cItem		:= ""
Local cClVl		:= ""
Local cSeek		:= ""

Local nVezes	:= 0
Local nTotVezes	:= 0 
Local nCont		:= 0 
Local nSaldoAnt	:= 0
Local nSaldoAtu	:= 0
Local nSaldoAntC:= 0
Local nSaldoAntD:= 0	
Local nSaldoAtuD:= 0
Local nSaldoAtuC:= 0
Local nSaldoDeb	:= 0
Local nSaldoCrd	:= 0 
Local nMeter	:= 0 

DEFAULT lAtSlBase	:= .T.

aCampos := { { "CONTA"		, "C", aTamConta[1], 0 },;  		// Codigo da Conta
			 { "CUSTO"		, "C", aTamCC[1]	, 0 },; 	 	// Codigo do Centro de Custo
	         { "ITEM"		, "C", aTamItem[1]	, 0 },; 	 	// Codigo do Item          
             { "CLVL"		, "C", aTamClVl[1]	, 0 }} 	 		// Codigo da Classe de Valor

cChave	:= "CONTA+CUSTO+ITEM+CLVL"

cArqTrb := CriaTrab(aCampos, .T.)

If ( Select ( "cArqTrb" ) <> 0 )
	dbSelectArea ( "cArqTrb" )
	dbCloseArea ()
Endif

dbUseArea( .T.,, cArqTrb, "cArqTrb", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndice	:= CriaTrab(Nil, .F.)

IndRegua("cArqTrb",cIndice,cChave,,,STR0001)  //"Selecionando Registros..."
             

//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSlBase
	oProcess := MsNewProcess():New({|lEnd|	Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cSaldos,oProcess,lAtSldBase)},"","",.F.)		
	oProcess:Activate()									
EndIf	

cFiltro	:= "CTI_FILIAL == '"+xFilial("CTI")+"' .And. CTI_MOEDA =='"+cMoeda+"' .And. CTI_TPSALD == '"+cSaldos+"' .And. "
cFiltro += "CTI_CONTA >= '"+cContaIni+"' .And. CTI_CONTA <= '"+cContaFim+"' .And. "
cFiltro += "CTI_CUSTO >= '"+cCCIni+"' .And. CTI_CUSTO <= '"+cCCFim+"' .And. "
cFiltro += "CTI_ITEM >= '"+cItemIni+"' .And. CTI_ITEM <= '"+cItemFim+"' .And. "
cFiltro += "CTI_CLVL >= '"+cClvlIni+"' .And. CTI_CLVL <= '"+cClvlFim+"' .And. "
If cTpVlr == "M"
	cFiltro += "DTOS(CTI_DATA) >= '" +DTOS(dDataIni)+"' .And. DTOS(CTI_DATA) <= '"+DTOS(dDataFim)+"'"
Else
	cFiltro	+= "DTOS(CTI_DATA) <= '" +DTOS(dDataFim)+"'"
Endif

//Filtrar o CTI 
dbSelectArea("CTI")
dbSetOrder(1)           
Set filter to &(cFiltro)


//Gravar no arquivo de trabalho as combinacoes das 4 entidades existentes na tabela CTI
While !Eof()                                                                          
	dbSelectArea("cArqTrb")
	dbSetOrder(1)       
	
	If  ( CTI->CTI_FILIAL <> xFilial("CTI") .Or. CTI->CTI_MOEDA <> cMoeda .Or. CTI->CTI_TPSALD <> cSaldos ) .Or. ;
		( CTI->CTI_CONTA < cContaIni .Or. CTI->CTI_CONTA > cContaFim ) .Or. ;
		( CTI->CTI_CUSTO < cCCIni .Or. CTI->CTI_CUSTO > cCCFim) .Or. ;
		( CTI->CTI_ITEM < cItemIni .Or. CTI->CTI_ITEM > cItemFim) .Or. ;
		( CTI->CTI_CLVL < cClVlIni .Or. CTI->CTI_CLVL > cClVlFim)
		dbSelectArea("CTI")
		dbSkip()
	EndIf		
	dbSelectArea("cArqTrb")
		
	If cSeek <> CTI->CTI_CONTA+CTI->CTI_CUSTO+CTI->CTI_ITEM+CTI->CTI_CLVL
		If !MsSeek(CTI->CTI_CONTA+CTI->CTI_CUSTO+CTI->CTI_ITEM+CTI->CTI_CLVL)
			dbAppend()
			Replace CONTA With CTI->CTI_CONTA
			Replace CUSTO With CTI->CTI_CUSTO
			Replace ITEM With CTI->CTI_ITEM		
			Replace CLVL With CTI->CTI_CLVL
		EndIf            
		cSeek	:= CTI->CTI_CONTA+CTI->CTI_CUSTO+CTI->CTI_ITEM+CTI->CTI_CLVL
	Else
		dbSelectArea("CTI")
		dbSkip()
	EndIf
End

dbSelectArea("CTI")
Set filter to 
 
dbSelectArea("cArqTrb")
dbGotop()
While !Eof() 


	cConta	:= cArqTrb->CONTA
	cCusto	:= cArqTrb->CUSTO
	cItem	:= cArqTrb->ITEM
	cClVl	:= cArqTrb->CLVL
	
	dbSelectArea("cArqTmp")
	dbSetOrder(1)	
	If !MsSeek(cArqTrb->&(cChave1))
		dbAppend()
		Replace CONTA 		With cConta
		Replace CUSTO		With cCusto
		Replace ITEM	 	With cItem
		Replace CLVL    	With cClVl
	EndIf		

	nTotVezes := Len(aMeses)

	For nVezes := 1 to nTotVezes
		aSaldoAnt := SaldoCTI(	cConta,cCusto,cItem,cClvl,aMeses[nVezes][2],cMoeda,cSaldos,,lImpAntLP,dDataLP)
		aSaldoAtu := SaldoCTI(	cConta,cCusto,cItem,cClvl,aMeses[nVezes][3],cMoeda,cSaldos,,lImpAntLP,dDataLP)
		
		For nCont := 1 To Len(aSaldoAnt)
			aSaldoAnt[nCont] := Round(NoRound((aSaldoAnt[nCont]/nDivide),3),2)
		Next nCont
				
		For nCont := 1 To Len(aSaldoAtu)
			aSaldoAtu[nCont] := Round(NoRound((aSaldoAtu[nCont]/nDivide),3),2)
		Next nCont
			
		nSaldoAntD 	:= aSaldoAnt[7]
		nSaldoAntC 	:= aSaldoAnt[8]
	
		nSaldoAtuD 	:= aSaldoAtu[4]
		nSaldoAtuC 	:= aSaldoAtu[5] 

		nSaldoDeb  := nSaldoAtuD - nSaldoAntD
		nSaldoCrd  := nSaldoAtuC - nSaldoAntC			
			
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		If cTpVlr == 'M'
			&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoCrd-nSaldoDeb)
		ElseIf cTpVlr == 'S'
			&("COLUNA"+Alltrim(Str(nVezes,2))) := (nSaldoAtuC-nSaldoAtuD)			
		EndIf
		aSaldoAnt	:= {}
		aSaldoAtu	:= {}		
	Next			
		
   	dbSelectArea("cArqTrb")
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"		
	   		oMeter:Set(nMeter)
		EndIf	
	EndIf
Enddo

If Select("cArqTrb") == 0
	FErase(cArqTrb+GetDBExtension())
	FErase(cArqTrb+OrdBagExt())
EndIF	


RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTIBlnQry ºAutor  ³Simone Mie Sato     º Data ³  11/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Classe de Valor                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTIBlnQry(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cClVlIni,cClVlFim,cMoeda,;
					cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CTI_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1

Local lCT1EXDTFIM	:= CtbExDtFim("CT1")
Local lCTHEXDTFIM	:= CtbExDtFim("CTH")
Local cQryFil	:= ""
Local cTmpCTIFil

DEFAULT aSelFil	:= {}
DEFAULT lTodasFil   := .F.
DEFAULT aTmpFil	:= {}
DEFAULT lImpAntLP	:= .F.
DEFAULT dDataLP		:= CTOD("  /  /  ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CTI_FILIAL " + GetRngFil( aSelFil, "CTI", .T., @cTmpCTIFil )
	aAdd(aTmpFil, cTmpCTIFil)
Endif

cQuery := " SELECT CTH_CLVL CLVL,CT1_CONTA CONTA,CT1_NORMAL NORMAL, CT1_RES CTARES, CT1_GRUPO GRUPO, "
cQuery += " 	CT1_CTASUP SUPERIOR, CTH_RES CLVLRES, CTH_CLSUP CLSUP, CT1_CLASSE TIPOCONTA, CTH_CLASSE TIPOCLVL,  	"

If lCT1EXDTFIM
	cQuery += "		CT1_DTEXSF CT1DTEXSF, "
EndIf	
If lCTHEXDTFIM
	cQuery += " 	CTH_DTEXSF CTHDTEXSF, "	
EndIf

////////////////////////////////////////////////////////////
//// TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO
////////////////////////////////////////////////////////////
cCampUSU  := ""										//// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
If !Empty(cFILUSU)									//// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
	aStrSTRU := CT1->(dbStruct())				//// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
	nStruLen := Len(aStrSTRU)						
	For nStr := 1 to nStruLen                       //// LE A ESTRUTURA DA TABELA 
		cCampUSU += aStrSTRU[nStr][1]+","			//// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
	Next
Endif                
cQuery += cCampUSU									//// ADICIONA OS CAMPOS NA QUERY
////////////////////////////////////////////////////////////		

If cMoeda == '01'
	cQuery += "		CT1_DESC01 DESCCTA, CTH_DESC01 DESCCLVL, "                                                   	
Else
	cQuery += "		CT1_DESC"+cMoeda+" DESCCTA, CTH_DESC"+cMoeda+" DESCCLVL, CT1_DESC01 DESCCTA01, CTH_DESC01 DESCCV01, "                                                   	
EndIf
cQuery += " 	(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL  "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTDB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL  "
	Else
		cQuery += " 			WHERE ARQ2.CTH_CLVL	= CTI_CLVL  "
	Endif
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
Else
	cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
Endif
cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOANTCR, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL  "
	Else
		cQuery += " 			WHERE ARQ2.CTH_CLVL	= CTI_CLVL  "
	Endif
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "  
EndIf

cQuery += " 		(SELECT SUM(CTI_DEBITO) "
cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDODEB, "

If lImpAntLP
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
EndIf

cQuery += " 		(SELECT SUM(CTI_CREDIT) "
cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Else
	cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
Endif
cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
cQuery += " 			AND CTI.D_E_L_E_T_ = '') SALDOCRD "

If lImpAntLP
	cQuery += ", 		(SELECT SUM(CTI_CREDIT) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "	
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CTI_LP = 'Z' AND ((CTI_DTLP <> ' ' AND CTI_DTLP >= '"+DTOS(dDataLP)+"') OR (CTI_DTLP = '' AND CTI_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ARQ, "+RetSqlName("CTH")+" ARQ2 "
cQuery += " 	WHERE ARQ.CT1_FILIAL = '"+xFilial("CT1")+"' "
cQuery += " 	AND ARQ.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
cQuery += " 	AND ARQ.CT1_CLASSE = '2' "    

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND  ARQ2.CTH_FILIAL = '"+xFilial("CTH")+"' "
cQuery += " 	AND ARQ2.CTH_CLVL BETWEEN '"+cClVlIni+"' AND '"+cClVlFim+"' "
cQuery += " 	AND ARQ2.CTH_CLASSE = '2' "

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ARQ2.CTH_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CLVL DO MESMO SETOFBOOKS
Endif

cQuery += " 	AND ARQ.D_E_L_E_T_ = '' "
cQuery += " 	AND ARQ2.D_E_L_E_T_ = '' "
    
If !lVlrZerado .and. !lImpAntLP
	cQuery += " 	AND ((SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Else
		cQuery += " 			WHERE CTI_DATA <  '"+DTOS(dDataIni)+"' "
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 		(SELECT SUM(CTI_DEBITO) "
	cQuery += "			 	FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "		
	cQuery += " 		(SELECT SUM(CTI_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CTI")+" CTI "
	If !lTodasFil
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Else
		cQuery += " 			WHERE CTI_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	Endif
	cQuery += " 			AND ARQ2.CTH_CLVL	= CTI_CLVL "
	cQuery += " 			AND CTI_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CTI_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND ARQ.CT1_CONTA	= CTI_CONTA "
	cQuery += " 			AND CTI.D_E_L_E_T_ = '') <> 0 )"		
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)
    
If lCT1EXDTFIM
	TcSetField("TRBTMP","CT1DTEXSF","D",8,0)
	TCSetField("TRBTMP","CT1_DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXIS","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLIN","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLFI","D",8,0)
EndIf
If lCTHEXDTFIM
	TcSetField("TRBTMP","CTHDTEXSF","D",8,0)
EndIf

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

If lImpAntLP
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
EndIf

RestArea(aAreaQry)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtEntCtSup ³Autor  ³ Simone Mie Sato       ³ Data ³ 16.05.05 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de sinteticas de entidade/conta                 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtEntCtSup(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cMoeda,aSetOfBook) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMeter	= Objeto oMeter                     	               		 ³±±
±±³          ³ oText 	= Objeto oText                      	                	 ³±±
±±³          ³ oDlg  	= Objeto oDlg                       	                	 ³±±
±±³          ³ lEnd 	 = Acao do CodeBlock                 	                	 ³±±
±±³          ³ cAlias	= Alias a ser utilizado             	               		 ³±±
±±³          ³ lNImpMov = Se imprime entidades sem movimento		               	 ³±±
±±³          ³ cMoeda	= Moeda                              	              		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtEntCtSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,nComp, cEntid_De, cEntid_Ate,lEntSint)
		
Local aSaveArea	:= GetArea()				

Local cCadastro	:= ""
Local cSuperior	:= ""
Local cCpoSup	:= ""
Local cIndice	:= ""
Local cEntid 	:= ""
Local cEntidG	:= ""
Local cCodRes	:= ""
Local cTipoEnt  := ""
Local cContaSup	:= ""
Local cDesc		:= ""
Local cDescEnt  := "" 
Local cEntSup   := ""

Local nIndex	:= 0
Local nSaldoAnt := 0
Local nSaldoAtu := 0
Local nSaldoDeb := 0
Local nSaldoCrd := 0
Local nMovimento:= 0
Local nRegTmp 	:= 0
Local nReg		:= 0
Local nCol		:= 1
Local lEstour	:= .F.
Local lFaixa  := .F.
Local aRecAux 	:= {}

DEFAULT nComp		:= 0			///SE FOR COMPARATIVO MES A MES INDICAR A QUANTIDADE DE COLUNAS
DEFAULT cEntid_De	:= ""
DEFAULT cEntid_Ate	:= "" 
Default lEntSint	:= .F.

If ! Empty(cEntid_Ate)
	lFaixa := .T.
EndIf

Do Case
	Case cAlias == 'CT3'
		cCadastro 	:= "CTT"
		cSuperior	:= 'CTT_FILIAL + CTT_CCSUP'
		cCpoSup		:= 'CTT_CCSUP'
	Case cAlias == 'CT4'                        
		cCadastro 	:= "CTD"
		cSuperior	:= 'CTD_FILIAL + CTD_ITSUP'
		cCpoSup		:= 'CTD_ITSUP'
	Case cAlias == 'CTI'
		cCadastro 	:= "CTH"
		cSuperior	:= 'CTH_FILIAL + CTH_CLSUP'
		cCpoSup		:= 'CTH_CLSUP'
EndCase	

dbSelectArea("CT1")
lEstour := CT1->(FieldPos("CT1_ESTOUR")) <> 0
DbSelectArea(cCadastro)

If !Empty(cSuperior) .And. Empty(IndexKey(5))
	IndRegua(cCadastro, cIndice := (CriaTrab(, .F. )), cSuperior,,, STR0001)
	nIndex:=RetIndex(cCadastro)+1
	dbSelectArea(cCadastro)
	#IfNDef TOP
		dbSetIndex(cIndice+OrdBagExt())	
	#Endif
Else
	nIndex := 5
Endif

dbSelectArea("cArqTmp")	
If lEstour .and. cArqTmp->(FieldPos("ESTOUR")) <> 0
	lEstour := .T.
Else
	lEstour := .F.
EndIf
dbGoTop()  
If ValType(oMeter) == "O"
	nMeter	:= 0
	oMeter:SetTotal(cArqTmp->(RecCount()))
	oMeter:Set(0)	
EndIf 

While cArqTmp->(!Eof())

	If aScan( aRecAux, StrZero(Recno(),10) ) > 0
		dbSkip()
		Loop
	EndIf
	nRegTmp := Recno()      
	If cAlias == 'CT3' 
		cEntid 	 := cArqTmp->CUSTO
		cCodRes	 := cArqTmp->CCRES
		cTipoEnt := cArqTmp->TIPOCC
		cDescEnt := cArqTmp->DESCCC
	ElseIf cAlias == 'CT4'      	
		cEntid 	 := cArqTmp->ITEM
		cCodRes	 := cArqTmp->ITEMRES
		cTipoEnt := cArqTmp->TIPOITEM
		cDescEnt := cArqTmp->DESCITEM
	ElseIf cAlias == 'CTI'
		cEntid 	 := cArqTmp->CLVL
		cCodRes	 := cArqTmp->CLVLRES
		cTipoEnt := cArqTmp->TIPOCLVL
		cDescEnt := cArqTmp->DESCCLVL
	EndIf
    
	If cTipoEnt == "1"
		dbSkip()
		Loop
	EndIf

	If nComp < 2                        
		nSaldoAnt:= SALDOANT
		nSaldoAtu:= SALDOATU
		nSaldoDeb:= SALDODEB
		nSaldoCrd:= SALDOCRD   
		nMovimento:= MOVIMENTO
	Else
		For nCol := 1 to nComp
			&("nMov"+ALLTRIM(STR(INT(nCol)))) := &("cArqTmp->MOVIMENTO"+ALLTRIM(STR(INT(nCol))))
		Next
	EndIf

	DbSelectArea(cCadastro)
	cEntidG := cEntid
	
	dbSetOrder(1)
	
	MsSeek(xFilial(cCadastro)+cEntidG)
		
	While !Eof() .And. &(cCadastro + "->" + cCadastro + "_FILIAL") == xFilial(cCadastro)
	
        nReg := cArqTmp->(Recno())
		dbSelectArea("CT1")	
		dbSetOrder(1)      
		cContaSup := cArqTmp->CONTA
		MsSeek(xFilial("CT1")+ cContaSup)
		
		If cEntid = cEntidG
			cContaSup := CT1->CT1_CTASUP
			MsSeek(xFilial("CT1")+ cContaSup)
		Endif
		
		While !Eof() .And. CT1->CT1_FILIAL == xFilial("CT1")
	
			cDesc := &("CT1->CT1_DESC"+cMoeda)
			If Empty(cDesc)		// Caso nao preencher descricao da moeda selecionada
				cDesc := CT1->CT1_DESC01
			Endif
	
			cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC"+cMoeda)
			If Empty(cDescEnt)		// Caso nao preencher descricao da moeda selecionada
				cDescEnt := &(cCadastro + "->" + cCadastro + "_DESC01")
			Endif
			cCodRes  := &(cCadastro + "->" + cCadastro + "_RES")
			cTipoEnt := &(cCadastro + "->" + cCadastro + "_CLASSE")  

		   	If cAlias == 'CT3'   
				cEntSup  := &(cCadastro + "->" + cCadastro + "_CCSUP")  
			ElseIf cAlias == 'CT4'      	
				cEntSup  := &(cCadastro + "->" + cCadastro + "_ITSUP")  
		
			ElseIf cAlias == 'CTI'
				cEntSup  := &(cCadastro + "->" + cCadastro + "_CLSUP")  
			EndIf    
			  
			dbSelectArea("cArqTmp")
			dbSetOrder(1)      
		    
	  	    If  lEntSint .OR. cTipoEnt == '2'
		    
				If !MsSeek(cEntidG+cContaSup) 
			
					dbAppend()
					aAdd(aRecAux, StrZero(Recno(),10) )
					Replace CONTA		With cContaSup	
					Replace DESCCTA 	With cDesc
					Replace NORMAL   	With CT1->CT1_NORMAL
					Replace TIPOCONTA	With CT1->CT1_CLASSE
					Replace GRUPO		With CT1->CT1_GRUPO
					Replace CTARES		With CT1->CT1_RES
					Replace SUPERIOR	With CT1->CT1_CTASUP
					If lEstour
						Replace ESTOUR With CT1->CT1_ESTOUR
					EndIf							
					If cAlias == 'CT3' 
						Replace CUSTO With cEntidG		 
						Replace CCRES With cCodRes
						Replace TIPOCC With cTipoEnt
						Replace DESCCC With cDescEnt  
						Replace CCSUP With cEntSup
					ElseIf cAlias == 'CT4'
					    Replace ITEM With cEntidG
				    	Replace ITEMRES With cCodRes
					    Replace TIPOITEM With cTipoEnt
					    Replace DESCITEM With cDescEnt 
					  	Replace ITSUP With cEntSup
					ElseIf cAlias == 'CTI'
						Replace CLVL With cEntidG
						Replace CLVLRES With cCodRes  
						Replace TIPOCLVL With cTipoEnt
						Replace DESCCLVL WITH cDescEnt  
						Replace CLSUP With cEntSup
					EndIf 
				EndIf    
	  	 	
				If nComp < 2                        
					Replace	 SALDOANT With SALDOANT + nSaldoAnt
					Replace  SALDOATU With SALDOATU + nSaldoAtu
					Replace  SALDODEB With SALDODEB + nSaldoDeb
					Replace  SALDOCRD With SALDOCRD + nSaldoCrd
					If !lNImpMov
						Replace MOVIMENTO With MOVIMENTO + nMovimento
					Endif
				Else
					For nCol := 1 to nComp              
						&("cArqTmp->MOVIMENTO"+ALLTRIM(STR(INT(nCol)))) += &("nMov"+ALLTRIM(STR(INT(nCol))))
					Next
				EndIf
   		   Endif	
	
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(CT1->CT1_CTASUP) //.And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
				Exit
			EndIf
	
			dbSelectArea("cArqTmp")
			dbGoto(nRegTmp)
			dbSelectArea("CT1")
			cContaSup := CT1->CT1_CTASUP
			If Empty(cContaSup) .And. Empty(&(cCadastro + "->" + cCpoSup))
				dbSelectArea("cArqTmp")
				Replace NIVEL1 With .T.
				dbSelectArea("CT1")
			EndIf		
			MsSeek(xFilial("CT1")+ cContaSup)
		EndDo
		dbSelectArea("cArqTmp")
		dbGoto(nReg)
		DbSelectArea(cCadastro)
		cEntidG := &cCpoSup
		If Empty(cEntidG)		// Ultimo Nivel gerencial
			Exit
		EndIf
		If lFaixa .And. ( cEntidG<cEntid_De .Or. cEntidG>cEntid_Ate )   // se esta fora da faixa da entidade sai do loop tambem
			Exit
		EndIf
		MsSeek(xFilial(cCadastro)+cEntidG)
	EndDo
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)
	dbSkip()
	nMeter++
	If nMeter%1000 = 0
		If ValType(oMeter) == "O"    	
	   		oMeter:Set(nMeter)					
	  	EndIf
	 EndIf
EndDo

If ! Empty(cIndice)
	dbSelectArea(cCadastro)
	dbClearFil()
	RetIndex(cCadastro)
	dbSetOrder(1)
   	Ferase(cIndice + OrdBagExt()) 
Endif


Restarea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXSAL   ºAutor  ³microsiga           º Data ³  01/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a necessidade de executar a atualizacao de saldos  º±±
±±º          ³Na impressão dos relatórios quando utilizado MV_ATUSAL = N  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Need2Reproc(dDataFim,cMoeda,cTpSald,dDataIni)
Local lReturn 		:= .F.
DEFAULT dDataIni 	:= CTOD("01/01/80")

dData := GetCv7Date(cTpSald,cMoeda)

If dDataFim > dData
	dDataIni := dData
	If !IsBlind()
	   lReturn := MsgYesNo(STR0018+CRLF+STR0019+CRLF+STR0020,STR0021+" Saldo: "+cTPSald)	///"Saldos Desatualizados"#"Refazer os saldos p/ o relatório ?"#"Sim, efetua nova atualização de saldos"#"Não, emite relatório sem reprocessar saldos."
		If !lReturn .And. Type('TITULO') # "U" .and. Titulo <> Nil
			If !("Rascunho"$Titulo)
				TITULO := alltrim(TITULO)+" - Rascunho"
			EndIf
		EndIf		   
	EndIf
EndIf

Return(lReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetSldEnt ºAutor  ³ Totvs              º Data ³  16/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o saldo de uma entidade gerencial em tempo de      º±±
±±º          ³ processamento                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cEntidade = Codigo da Entidade em que se deseja consultar  º±±
±±º          ³ cCodVis   = Cod da visao gerencial da entidade chamadora.  º±±
±±º          ³ cOrdVis   = Cod da ordem da visao gerenc da entid chamadoraº±±
±±º          ³ nTpSaldo  = tipo de saldo a ser retornado.                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetSldEnt( cEntidade, cCodVis, cOrdVis, nTpSaldo, cArqTmp)
	Local aAreaCTS		:= CTS->( GetArea() )						// Posicao atual da tabela CTS (seguranca)
	Local aAreaTMP													// Posicao atual do arquivo temporario (seguranca)
	Local aReturn		:= {}										// Array com os saldos

	Default cCodVis		:= CTS->CTS_CODPLA
	Default cOrdVis		:= CTS->CTS_ORDEM
	Default nTpSaldo	:= 1										// Saldo Atual

	Default cArqTmp		:= "cArqTmp"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Protecao para evitar array out of bounds pois esta funcao³
	//³podera ser chamada a partir de formulas.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTpSaldo < 0 .OR. nTpSaldo > 8
		nTpSaldo := 1
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a entidade que esta consultando eh superior em³
	//³relacao a  entidade que  se quer o saldo  e verifica se  a³
	//³entidade  referenciada  no  parametro  faz parte da  visao³
	//³gerencial da entidade que esta consultando o saldo.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select( cArqTmp ) > 0
		aAreaTmp := &(cArqTmp)->( GetArea() )

		DbSelectArea( "CTS" )
		CTS->( DbSetOrder( 2 ) )
		If CTS->( DbSeek( xFilial( "CTS" ) + cCodVis + cEntidade ) )
			If Empty( cOrdVis ) .OR. cOrdVis > CTS->CTS_ORDEM
				DbSelectArea( cArqTmp )
				&(cArqTmp)->( DbSetOrder( 1 ) )
				If &(cArqTmp)->( DbSeek( cEntidade ) )
					aAdd( aReturn, &(cArqTmp)->( SALDOATU   ) )			// 01- Saldo Atual
					aAdd( aReturn, &(cArqTmp)->( SALDODEB   ) )			// 02- Debito na Data
					aAdd( aReturn, &(cArqTmp)->( SALDOCRD   ) )			// 03- Credito na Data
					aAdd( aReturn, &(cArqTmp)->( SALDOATUDB ) )			// 04- Saldo Atual Devedor
					aAdd( aReturn, &(cArqTmp)->( SALDOATUCR ) )			// 05- Saldo Atual Credor
					aAdd( aReturn, &(cArqTmp)->( SALDOANT   ) )			// 06- Saldo Anterior
					aAdd( aReturn, &(cArqTmp)->( SALDOANTDB ) )			// 07- Saldo Anterior Devedor
					aAdd( aReturn, &(cArqTmp)->( SALDOANTCR ) )			// 08- Saldo Anterior Credor
					aAdd( aReturn, &(cArqTmp)->( SALDOATU - SALDOANT) )    // 09- Saldo Anterior Credor
					
				EndIf
			EndIf
		EndIf

		RestArea( aAreaTMP )
		RestArea( aAreaCTS )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o tipo de saldo informado for igual a zero (0), a funcao³
	//³deve retornar o array com todos os saldos.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTpSaldo == 0
		Return aReturn
	EndIf

Return aReturn[ nTpSaldo ]


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetVarEnt ºAutor  ³ Totvs              º Data ³  14/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o saldo de uma entidade gerencial em tempo de      º±±
±±º          ³ processamento                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cEntidade = Codigo da Entidade em que se deseja consultar  º±±
±±º          ³ cCodVis   = Cod da visao gerencial da entidade chamadora.  º±±
±±º          ³ cOrdVis   = Cod da ordem da visao gerenc da entid chamadoraº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetVarEnt( cEntidade, cCodVis, cOrdVis )

Local nSaldo     := 0										// Saldo
Local aAreaCTS   := CTS->( GetArea() )				// Posicao atual da tabela CTS (seguranca)
Local aAreaTMP													// Posicao atual do arquivo temporario (seguranca)
Default cCodVis  := CTS->CTS_CODPLA
Default cOrdVis  := CTS->CTS_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a entidade que esta consultando eh superior em³
//³relacao a  entidade que  se quer o saldo  e verifica se  a³
//³entidade  referenciada  no  parametro  faz parte da  visao³
//³gerencial da entidade que esta consultando o saldo.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select( "cArqTmp" ) > 0
	aAreaTmp := cArqTmp->( GetArea() )
	
	DbSelectArea( "CTS" )
	CTS->( DbSetOrder( 2 ) )
	If CTS->( DbSeek( xFilial( "CTS" ) + cCodVis + cEntidade ) )
		//If cOrdVis > CTS->CTS_ORDEM //Verificar com Rafael
			DbSelectArea( "cArqTmp" )
			cArqTmp->( DbSetOrder( 1 ) )
			If cArqTmp->( DbSeek( cEntidade ) )
				nSaldo := cArqTmp->(SALDOATU-SALDOANT)
			EndIf
		//EndIf
	EndIf
	
	RestArea( aAreaTMP )
	RestArea( aAreaCTS )
EndIf

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheckCVO  ºAutor  ³microsiga           º Data ³  01/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existem saldos pendentes de atualizacao na tabe-º±±
±±º          ³la CVO.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CheckCVO(cFil)
Local oTimer
Local oSay2                   
Local oDlg                                                    
Local cMensagem                                                           
Local oBold
DEFAULT cFil	:=	xFilial('CVO')                  
If !IsBlind() .And.GetNewPar('MV_CTBCHKS',1) == 1           
	aRet	:=	CVORecs(cFil)
   If aRet[1] > 0
		cMensagem := STR0022 + Alltrim( Str( aRet[1] ) ) + STR0023 + aRet[2] + STR0024 + aRet[3]
		DEFINE MSDIALOG oDlg FROM 0,0 TO 134,304 TITLE STR0021 Of oMainWnd PIXEL
		DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
		@ 0, 0 BITMAP RESNAME "LOGIN" oF oDlg SIZE 35,155 NOBORDER WHEN .F. PIXEL
		@ 11 ,35  TO 13 ,400 LABEL '' OF oDlg PIXEL
		@ 3  ,37  SAY STR0025 Of oDlg PIXEL SIZE 130 , 9 FONT oBold
		@ 16 ,38  SAY oSay2 VAR cMensagem Of oDlg PIXEL SIZE 113 ,35
//		oBtn1:=	TButton():New(51,048,"Ver cuentas"	 , oDlg,{||	CVNContas(cFil), Eval(oBtn2:bAction) },32,10,,oDlg:oFont,.F.,.T.,.F.,,.F.,,,.F.)
		oBtn2:=	TButton():New(51,083, STR0026, oDlg,{||aRet:=	CVORecs(cFil), If(aRet[1]>0,(oSay2:SetText(STR0022+Alltrim(Str(aRet[1]))+STR0023 + aRet[2]+STR0024+aRet[3]),oSay2:Refresh()),oDlg:End()) },32,10,,oDlg:oFont,.F.,.T.,.F.,,.F.,,,.F.)
		oBtn3:=	TButton():New(51,118, STR0027, oDlg,{||oDlg:End()},32,10,,oDlg:oFont,.F.,.T.,.F.,,.F.,,,.F.)
		ACTIVATE MSDIALOG oDlg CENTERED 
	Endif
Endif

Return                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CVORECS   ºAutor  ³microsiga           º Data ³  01/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o nro de registros pendentes de atualizacao na tabe-º±±
±±º          ³la CVO.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CVORecs(cFil)
Local cAlias	:=	GetNextAlias()
Local cQuery	:=	""
Local aRet		:=	{0,"",""}

cQuery := "SELECT Count(*) CONTA, MAX(CVO_DATA) DATAMAX, MIN(CVO_DATA) DATAMIN "
cQuery += "FROM "+RetSqlName("CVO")+" CVO "
cQuery += "WHERE CVO.CVO_FILIAL ='"+cFil+"' AND "
cQuery += "CVO.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)		   

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.F.)

TCSetField(cAlias,"DATAMIN","D",8,0)	
TCSetField(cAlias,"DATAMAX","D",8,0)	

aRet	:={CONTA,Dtoc(DATAMIN),Dtoc(DATAMAX)}

dbCloseArea()                 

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaQryTot ºAutor  ³microsiga         º Data ³  01/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaQryTot(cTabela,cMoeda)
Local aCamposQry	:= {}
Local cQuery	:=	"SELECT "
Local nX
Local cGroup	:=	''

//Campos comuns a todas as interfaces
AADD(aCamposQry,{" CTT_CUSTO  "	,'CUSTO'		, 'CTT_CUSTO'  })
AADD(aCamposQry,{" CT1_CONTA  "	,'CONTA'		, 'CT1_CONTA'  })
AADD(aCamposQry,{" CT1_NORMAL "	,'NORMAL'	, 'CT1_NORMAL' })
AADD(aCamposQry,{" CT1_RES 	"	,'CTARES'	, 'CT1_RES' })
AADD(aCamposQry,{" CT1_CTASUP "	,'SUPERIOR'	, 'CT1_CTASUP' })
AADD(aCamposQry,{" CTT_RES    "	,'CCRES'		, 'CTT_RES   ' })
AADD(aCamposQry,{" CTT_CCSUP  "	,'CCSUP'		, 'CTT_CCSUP ' })
AADD(aCamposQry,{" CT1_CLASSE "	,'TIPOCONTA', 'CT1_CLASSE' })
AADD(aCamposQry,{" CTT_CLASSE "	,'TIPOCC'	, 'CTT_CLASSE' })

If cMoeda == '01'                        
	AADD(aCamposQry,{" CT1_DESC01 "	,'DESCCTA'	, 'CT1_DESC01' })
	AADD(aCamposQry,{" CTT_DESC01 "	,'DESCCC'	, 'CTT_DESC01' })
Else
	AADD(aCamposQry,{" CT1_DESC"+cMoeda,'DESCCTA', "CT1_DESC"+cMoeda })
	AADD(aCamposQry,{" CTT_DESC"+cMoeda,'DESCCC'	, 'CTT_DESC'+cMoeda })
	AADD(aCamposQry,{" CT1_DESC01 "	,'DESCCTA01', 'CT1_DESC01' })
	AADD(aCamposQry,{" CTT_DESC01 "	,'DESCCC01'	, 'CTT_DESC01' })
EndIf

If CtbExDtFim("CT1") 
	AADD(aCamposQry,{" CT1_DTEXSF "	,'CT1DTEXSF'	, 'CT1_DTEXSF' })
EndIf

If CtbExDtFim("CTT") 
	AADD(aCamposQry,{" CTT_DTEXSF "	,'CTTDTEXSF'	, 'CTT_DTEXSF' })
EndIf                           

If cTabela == "CT3"
	If TCGetDb() == "POSTGRES"		
		AADD(aCamposQry,{"CHAR(3) 'CT3' "	,'ALIAS'		, '' })
	Else			 
		AADD(aCamposQry,{" 'CT3' "	,'ALIAS'		, '' })
	Endif

	AADD(aCamposQry,{" ' ' "			,'DESCITEM'	, '' })
	AADD(aCamposQry,{" ' ' "			,'DESCCLVL'	, '' })

	If cMoeda <> '01'                        
		AADD(aCamposQry,{" ' ' "			,'DESCIT01'	, '' })
		AADD(aCamposQry,{" ' ' "			,'DESCCV01'	, '' })
	Endif

	AADD(aCamposQry,{" ' ' "			,'CLVL'		, '' })
	AADD(aCamposQry,{" ' ' "			,'CLVLRES'	, '' })
	AADD(aCamposQry,{" ' ' "			,'CLSUP'		, '' })
	AADD(aCamposQry,{" ' ' "			,'TIPOCLVL'	, '' })

	AADD(aCamposQry,{" ' ' "			,'ITEM'		, '' })
	AADD(aCamposQry,{" ' ' "			,'ITEMRES'	, '' })
	AADD(aCamposQry,{" ' ' "			,'TIPOITEM'	, '' })
				  
	If ctbExDtFim("CTD")
		AADD(aCamposQry,{" ' ' "	,'CTDDTEXSF'	, '' })
	EndIf

	If ctbExDtFim("CTH")
		AADD(aCamposQry,{" ' ' "	,'CTHDTEXSF'	, '' })
	EndIf

ElseIf cTabela == 'CT4'
	If TCGetDb() == "POSTGRES"		
		AADD(aCamposQry,{"CHAR(3) 'CT4' "	,'ALIAS'		, '' })
	Else			 
		AADD(aCamposQry,{" 'CT4' "	,'ALIAS'		, '' })
	Endif

	If cMoeda == '01'                        
		AADD(aCamposQry,{" CTD_DESC01 "		,'DESCITEM'	, 'CTD_DESC01' })
	Else
		AADD(aCamposQry,{" CTD_DESC"+cMoeda	,'DESCITEM', "CTD_DESC"+cMoeda })
		AADD(aCamposQry,{" CTD_DESC01 "		,'DESCIT01'	, 'CTD_DESC01' })
	Endif

	AADD(aCamposQry,{" CTD_ITEM 	"			,'ITEM'		, 'CTD_ITEM' })
	AADD(aCamposQry,{" CTD_RES  	"			,'ITEMRES'	, 'CTD_RES' })
	AADD(aCamposQry,{" CTD_CLASSE "			,'TIPOITEM'	, 'CTD_CLASSE' })
				  
	If ctbExDtFim("CTD")
		AADD(aCamposQry,{" CTD_DTEXSF "	,'CTDDTEXSF'	, 'CTD_DTEXSF' })
	EndIf

	AADD(aCamposQry,{" ' ' "			,'DESCCLVL'	, '' })

	If cMoeda <> '01'                        
		AADD(aCamposQry,{" ' ' "			,'DESCCV01'	, '' })
	Endif

	AADD(aCamposQry,{" ' ' "			,'CLVL'		, '' })
	AADD(aCamposQry,{" ' ' "			,'CLVLRES'	, '' })
	AADD(aCamposQry,{" ' ' "			,'CLSUP'		, '' })
	AADD(aCamposQry,{" ' ' "			,'TIPOCLVL'	, '' })

	If ctbExDtFim("CTH")
		AADD(aCamposQry,{" ' ' "	,'CTHDTEXSF'	, '' })
	EndIf

ElseIf cTabela == 'CTI1'
	If TCGetDb() == "POSTGRES"		
		AADD(aCamposQry,{"CHAR(3) 'CTI' "	,'ALIAS'		, '' })
	Else			 
		AADD(aCamposQry,{" 'CTI' "	,'ALIAS'		, '' })
	Endif

	If cMoeda == '01'                        
		AADD(aCamposQry,{" CTD_DESC01 "		,'DESCITEM'	, 'CTD_DESC01' })
		AADD(aCamposQry,{" CTH_DESC01 "		,'DESCCLVL'	, 'CTH_DESC01' })
	Else
		AADD(aCamposQry,{" CTD_DESC"+cMoeda	,'DESCITEM', "CTD_DESC"+cMoeda })
		AADD(aCamposQry,{" CTH_DESC"+cMoeda	,'DESCCLVL', "CTH_DESC"+cMoeda })
		AADD(aCamposQry,{" CTD_DESC01 "		,'DESCIT01', 'CTD_DESC01' })
		AADD(aCamposQry,{" CTH_DESC01 "		,'DESCCV01', 'CTH_DESC01' })
	Endif

	AADD(aCamposQry,{" CTD_ITEM 	"			,'ITEM'		, 'CTD_ITEM' 	})
	AADD(aCamposQry,{" CTD_RES  	"			,'ITEMRES'	, 'CTD_RES' 	})
	AADD(aCamposQry,{" CTD_CLASSE "			,'TIPOITEM'	, 'CTD_CLASSE' })
	AADD(aCamposQry,{" CTH_CLVL 	"			,'CLVL'		, 'CTH_CLVL' 	})
	AADD(aCamposQry,{" CTH_RES 	"			,'CLVLRES'	, 'CTH_RES' 	})
	AADD(aCamposQry,{" CTH_CLSUP	"			,'CLSUP'		, 'CTH_CLSUP' 	})
	AADD(aCamposQry,{" CTH_CLASSE "			,'TIPOCLVL'	, 'CTH_CLASSE' })
				  
	If ctbExDtFim("CTD")
		AADD(aCamposQry,{" CTD_DTEXSF "	,'CTDDTEXSF'	, 'CTD_DTEXSF' })
	EndIf

	If ctbExDtFim("CTH")
		AADD(aCamposQry,{" CTH_DTEXSF "	,'CTHDTEXSF'	, 'CTH_DTEXSF' })
	EndIf

ElseIf cTabela == 'CTI2'
	If TCGetDb() == "POSTGRES"		
		AADD(aCamposQry,{"CHAR(3) 'CTI' "	,'ALIAS'		, '' })
	Else			 
		AADD(aCamposQry,{" 'CTI' "	,'ALIAS'		, '' })
	Endif
	If cMoeda == '01'                        
		AADD(aCamposQry,{" CTH_DESC01 "		,'DESCCLVL'	, 'CTH_DESC01' })
	Else
		AADD(aCamposQry,{" CTH_DESC"+cMoeda	,'DESCCLVL', 'CTH_DESC'+cMoeda 	})
		AADD(aCamposQry,{" CTH_DESC01 "		,'DESCCV01', 'CTD_DESC01' 			})
	Endif

	AADD(aCamposQry,{" CTH_CLVL 	"			,'CLVL'		, 'CTH_CLVL' 	})
	AADD(aCamposQry,{" CTH_RES 	"			,'CLVLRES'	, 'CTH_RES' 	})
	AADD(aCamposQry,{" CTH_CLSUP	"			,'CLSUP'		, 'CTH_CLSUP' 	})
	AADD(aCamposQry,{" CTH_CLASSE "			,'TIPOCLVL'	, 'CTH_CLASSE' })

	If ctbExDtFim("CTH")
		AADD(aCamposQry,{" CTH_DTEXSF "	,'CTHDTEXSF'	, 'CTH_DTEXSF' })
	EndIf

	AADD(aCamposQry,{" ' ' "		,'DESCITEM'	, '' })
	If cMoeda <> '01'
		AADD(aCamposQry,{" ' ' "	,'DESCIT01', ''	})
	Endif				  

	AADD(aCamposQry,{" ' ' 	"	,'ITEM'		, '' 	})
	AADD(aCamposQry,{" ' ' 	"	,'ITEMRES'	, '' 	})
	AADD(aCamposQry,{" ' ' 	"	,'TIPOITEM'	, '' 	})

	If ctbExDtFim("CTD")
		AADD(aCamposQry,{" '' "	,'CTDDTEXSF'	, '' })
	EndIf
Endif

aSort(aCamposQry,,,{|x,y| x[2] < y[2] })

For nX := 1 To Len(aCamposQry)
	cQuery	+=	Alltrim(aCamposQry[nX,1])+" "+aCamposQry[nX,2]+" ,"
	If Empty(aCamposQry[nX,3])
		cGroup	+=	Alltrim(Str(nX))+","
	Else
		cGroup	+=	aCamposQry[nX,3]+","
	Endif	
Next

cQuery 	+= "SUM(SALDOANTDB) AS SALDOANTDB,SUM(SLDLPANTDB) AS SLDLPANTDB,SUM(SALDOANTCR) AS SALDOANTCR,SUM(SLDLPANTCR) AS SLDLPANTCR,SUM(SALDODEB) AS SALDODEB,SUM(MOVLPDEB) AS MOVLPDEB,SUM(SALDOCRD) AS SALDOCRD,SUM(MOVLPCRD) AS MOVLPCRD "  +CRLF
cQuery 	+= "  FROM ( "+CRLF

Return {cQuery,Substr(cGroup,1,Len(cGroup)-1)}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTDelTmpFiles³ Autor ³ Bruno Sobieski        ³ Data ³ 21.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa do banco de dados as teabelas temporarias criadas em al-³±±
±±³          ³ guma funcoes de geracao do arquivo temporario da CTGerPlan()  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CtbXSal                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTDelTmpFil()                                                       
Local nX

For nX:= 1 To Len( __aTmpTCFil )
	If TcCanOpen( __aTmpTCFil[nX] )
		TCDELFILE( __aTmpTCFil[nX] )
	Endif	
Next

//DEVE SER VAZIO E NAO NULO, PARA EVITAR ERROS EM CHAMADAS DESDE OUTRAS ROTINAS
__aTmpTCFil	:=	{}

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetSldVis ºAutor  ³ Totvs              º Data ³  02/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o saldo de uma visao gerencial                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCodVis   = Cod da visao gerencial da entidade chamadora.  º±±
±±º          ³ nTpSaldo  = o saldo que devera ser retornado.              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetSldVis( 	cCodVis, nTpSaldo, oMeter, oText, oDlg, ;
						lEnd, dFinalA, dFinal, cSaldos, lVlrZerado, ;
						cMoedaDesc, lMovPeriodo, aSetOfBook, cMoeda, ;
						lImpAntLP, dDataLP, lConsSaldo, cEntidade,aSelFil )

	Local aAreaCTS		:= CTS->( GetArea() )						// Posicao atual da tabela CTS (seguranca)
	Local aReturn		:= {0,0,0,0,0,0,0,0}						// Array com os saldos
	Local aAux   		:= {}										// Array com os saldos
	Local nInc			:= 1
	Local aCpyBook		:= aClone( aSetOfBook )
	Local cArqTmp2		:= NIL // ""

	Default nTpSaldo	:= 1										// Saldo Atual
	Default cEntidade := ""
	Default aSelFil := {}

	If Empty(cEntidade) // Caso não seja informada a entidade totalizadora
		cEntidade := CTBTotVis(cCodVis)  	
	EndIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Protecao para evitar array out of bounds pois esta funcao³
	//³podera ser chamada a partir de formulas.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTpSaldo < 0 .OR. nTpSaldo > 8
		nTpSaldo := 1
	EndIf

	DbSelectArea( "CTS" )
	CTS->( DbSetOrder( 2 ) )
	If CTS->( DbSeek( xFilial( "CTS" ) + cCodVis ) )
		aCpyBook[5] := cCodVis
		CTGerPlan(		/*01*/,;
						/*02*/,;
						/*03*/,;
						/*04*/,;
						/*05*/@cArqTmp2,;
						/*06*/dFinalA+1,;
						/*07*/dFinal,;
						/*08*/"",;
						/*09*/"",;
						/*10*/"",;
						/*11*/Repl("Z", TamSx3("CT1_CONTA")[1]),;
						/*12*/"",;
						/*13*/Repl("Z", TamSx3("CTT_CUSTO")[1]),;
						/*14*/"",;
						/*15*/Repl("Z", TamSx3("CTD_ITEM")[1]),;
						/*16*/"",;
						/*17*/Repl("Z", TamSx3("CTH_CLVL")[1]),;
						/*18*/cMoeda,;
						/*19*/cSaldos,;
						/*20*/aCpyBook,;
						/*21*/,;
						/*22*/"",;
						/*23*/Repl("Z", 20),;
						/*24*/,;
						/*25*/,;
						/*26*/,;
						/*27*/,;
						/*28*/,;
						/*29*/lImpAntLP,;
						/*30*/dDataLP,;
						/*31*/,;
						/*32*/lVlrZerado,;
						/*33*/,;
						/*34*/,;
						/*35*/,;
						/*36*/,;
						/*37*/,;
						/*38*/,;
						/*39*/,;
						/*40*/,;
						/*41*/,;
						/*42*/,;
						/*43*/,;
						/*44*/,;
						/*45*/,;
						/*46*/,;
						/*47*/,;
						/*48*/,;
						/*49*/,;
						/*50*/,;
						/*51*/,;
						/*52*/,;
						/*53*/,;
						/*54*/,;
						/*55*/,;
						/*56*/,;
						/*57*/cMoedaDesc,;
						/*58*/lMovPeriodo,;
						/*59*/aSelFil,;
						/*60*/,;
						/*61*/.T.,;
						/*62*/lConsSaldo,;
						/*63*/,;
						/*64*/ "cSldVis") // 64-cArqAux     = Arquivo auxiliar permitindo a recursividade

		While CTS->( !Eof() ) .AND. CTS->CTS_FILIAL == xFilial( "CTS" ) .AND. CTS->CTS_CODPLA == cCodVis
			If AllTrim( CTS->CTS_CONTAG ) == Alltrim(cEntidade)
				aAux := GetSldEnt( CTS->CTS_CONTAG /* cEntidade */,;
				                   CTS->CTS_CODPLA /* cCodVis */,;
				                   "" /* cOrdVis */,;
				                   0 /* nTpSaldo 0->RETORNA ARRAY */,;
				                   "cSldVis" /* cArqTmp */;
				                 )
				For nInc := 1 To Len( aReturn )
					aReturn[nInc] += aAux[nInc]
				Next
			EndIf

			CTS->( DbSkip() )
		End

		cSldVis->( DbCloseArea() )
	EndIf

	RestArea( aAreaCTS )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o tipo de saldo informado for igual a zero (0), a funcao³
	//³deve retornar o array com todos os saldos.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTpSaldo == 0
		Return aReturn
	EndIf

Return aReturn[ nTpSaldo ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBTotVis  ºAutor  ³Alvaro Camillo Netoº Data ³  09/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo da entidade totalizadora da visão          º±±
±±º          ³gerencial                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBTotVis(cVisao)     
Local aArea 		:= GetArea()
Local cEntidade   := ""
Local cFilCTS		:= xFilial("CTS") 
CTS->(dbSetOrder(1)) //CTS_FILIAL+CTS_CODPLA+CTS_ORDEM+CTS_LINHA
CTS->(MsSeek(cFilCTS + cVisao ))

While CTS->(CTS_FILIAL+CTS_CODPLA) == cFilCTS + cVisao .And. CTS->(!EOF())
	If CTS->CTS_TOTVIS == '1'
		cEntidade := CTS->CTS_CONTAG 
		Exit
	EndIf
	CTS->(dbSkip())
EndDo 

RestArea(aArea)	

Return cEntidade

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetSldMov ºAutor  ³ Totvs              º Data ³  20/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o movimento do periodo de um determinada entidade  º±±
±±º          ³ gerencial                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cEntidade = Codigo da Entidade em que se deseja consultar  º±±
±±º          ³ cCodVis   = Cod da visao gerencial da entidade chamadora.  º±±
±±º          ³ cOrdVis   = Cod da ordem da visao gerenc da entid chamadoraº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetSldMov( cConteudo, dDataIni, dDataFim, cMoeda,aSelFil )
Local aSaldo	 	:= { 0, 0 } // Saldo Anterior; Saldo Atual
Local aResult		:= {}
Local aFiltros		:= CTBSplit( cConteudo, ",", 9 )
Local cSPMVT		:= xProcedure( "CTBMVT" )
Local cContaBase	:= ""
Local cCustoBase	:= ""
Local cItemBase		:= ""
Local cClassBase	:= ""
Local cContaPar		:= ""
Local cCustoPar		:= ""
Local cItemPar		:= ""
Local cClassPar		:= ""
Local cOrigem		:= ""

Local aArea 		:= GetArea()
Local lQry			:= .F.
Local cQuery		:= Nil
Local cCT2Alias		:= GetNextAlias()
Local cFil			:= "" 
Local nX				:= 0

DEFAULT cMoeda		:= "01"
Default aSelFil := {}

// Esta implementacao eh especifica para TOP por questoes de performance
If TcSrvType() == "AS/400"
	Return aSaldo
EndIf

#IFNDEF TOP
	Return aSaldo
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento Multifilial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSelFil) > 1 .And. !Empty(xFilial("CT2")) 
	For nX := 1 to Len(aSelFil)
		cFil += xFilial("CT2",aSelFil[nX]) + "/"  	
	Next nX
	cFil := Left(cFil,Len(cFil)-1)
	cFil := FormatIn(cFil,"/")
Else
	cFil := xFilial("CT2") 
EndIf

//Atribui em variaveis para melhor entendimento
cContaBase	:= aFiltros[1]	// Este item eh obrigatorio
cCustoBase	:= IIF( aFiltros[2] == NIL, "", aFiltros[2] )
cItemBase	:= IIF( aFiltros[3] == NIL, "", aFiltros[3] )
cClassBase	:= IIF( aFiltros[4] == NIL, "", aFiltros[4] )
cContaPar	:= IIF( aFiltros[5] == NIL, "", aFiltros[5] )
cCustoPar	:= IIF( aFiltros[6] == NIL, "", aFiltros[6] )
cItemPar	:= IIF( aFiltros[7] == NIL, "", aFiltros[7] )
cClassPar	:= IIF( aFiltros[8] == NIL, "", aFiltros[8] )
cOrigem		:= IIF( aFiltros[9] == NIL, "", aFiltros[9] )


CriaSPMVT(cFil)
lSPMVT := TCSPExist( cSPMVT )

If Select( "cArqTmp" ) > 0
	If lSPMVT
		// Executar procedure
		aResult	:= TCSPEXEC( 	xProcedures( "CTBMVT" ),;
								DtoS( dDataIni ),;				//Data Inicial
								DtoS( dDataFim ),;				//Data Final
	 							cContaBase,;					//Conta Debito
	 							cCustoBase,;					//C.C Debito
	 							cItemBase,;						//Item Cont. Debito
	 							cClassBase,;					//Classe Vl. Debito
	 							cContaPar,;						//Conta Credito
	 							cCustoPar,;						//C.C Credito
	 							cItemPar,;						//Item Cont. Credito
	 							cClassPar,;						//Classe Vl. Credito
	 							cOrigem,;						//Origem do Lancamento
	 							cMoeda )							//Moeda

		If Empty( aResult )
			If !__lBlind
				MsgAlert( STR0028 + " " + cProc + ": " + TCSqlError() ) // "Erro executando a Stored Procedure"
			EndIf

		ElseIf aResult[1] != 6
			If !__lBlind
				MsgAlert( STR0029 + ": " + TCSqlError() ) // "Erro calculando movimentos"
			EndIf

			 // aResult[1] = 1 -> Erro calculando mvto deb ant
			 // aResult[1] = 2 -> Nao passou nenhum dos prioritarios (conta base, ccusto base, item base ou ClVl base)
			 // aResult[1] = 3 -> Erro calculando mvto cred ant
			 // aResult[1] = 4 -> Erro calculando mvto deb
			 // aResult[1] = 5 -> Erro calculando mvto cred
			 // aResult[1] = 6 -> Ok
			 // aResult[1] < 1 ou > 6 -> ?????????
		Else // Tudo Ok !
			 // aResult[2] = Movimento Ant
			 // aResult[3] = Movimento Atu
		EndIf
	EndIf

	If !Empty( aResult ) .AND. Len( aResult ) >= 3
		aSaldo := { aResult[2], aResult[3] } // Saldo Anterior; Saldo Atual
	EndIf
EndIf

RestArea( aArea )

Return aSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXSLD   ºAutor  ³ Acacio Egas        º Data ³  11/24/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualização de saldo por cubo.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbAtuSld(cAliasCT2,cConfig,cMoeda,cTipoMov,nValor,dData)

Local aArea		:= GetArea()
Local aAreaCVX	:= CTX->(GetArea())
Local cChave	:= ""
Local nPos		:= 1
Local lNotBlind	:= !IsBlind()
Local nX,nY

Default cAliasCT2	 	:= "CT2"

If aCubsCTB == NIL
	aCubsCTB := CTB_ChvCube()
EndIf

dbSelectArea("CVX")
dbSetOrder(1)
dbSelectArea("CVY")
dbSetOrder(1)

 For nX := 1 to Len(aCubsCTB)
		For nY:=1 to Len(aCubsCTB[nX,2])
			If cTipoMov=="D"
				cChave += If(nY>1,"+","") + "CT2->" + aCubsCTB[nX,2,nY,5,1]
			Else
				cChave += If(nY>1,"+","") + "CT2->" + aCubsCTB[nX,2,nY,5,2]
			EndIf
		Next
		cChave := (cAliasCT2)->(Padr(&(StrTran(cChave,'CT2->',cAliasCT2+'->')),Len(CVX->CVX_CHAVE)))
		WriteSld( cAliasCT2 , aCubsCTB[nX,1] , cMoeda , cTipoMov , nValor , dData , cChave )

Next

RestArea(aAreaCVX)
RestArea(aArea)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXSLD   ºAutor  ³ Acacio Egas        º Data ³  11/24/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualização de saldo por cubo.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function WriteSld(cAliasCT2,cConfig,cMoeda,cTipoMov,nValor,dData,cChave)
Local aArea	 := GetArea()
Local dDataFim
Local aAreaSave
Local cChaver	 	:=	""
Local cChavSin	 	:=	""
Local lContinua   := .T. // continua com o processamento
Local nZ, nPosConfig, nPosTpSald, nPosCpo, aCubeAux		
Local aNivChave :={"","","","","",""}
Local cTpSald:= ""

Private AUXCHAVE	:= ""
Private aResult  := {} 

dbSelectArea("CVX")

//inicia o semaforo
While !LockByName(xFilial("CVX")+cConfig+cMoeda+cChave,.T.,.T.,.T.)
	Sleep(1)
EndDo

//grava a chave quebradas por nivel do cubo gerencial e tipo de saldo
nPosConfig := aScan(aCubsCTB, {|x| Alltrim(x[1]) == Alltrim(cConfig) } )  //procura o cubo

aCubeAux := aCubsCTB[nPosConfig, 2]
nPosTpSald := aScan(aCubeAux, {|x| Alltrim(x[1])=="SX5SL" }) //procura dimensao tipo saldo

For nZ := 1 TO Len(aCubeAux)
	//grava a chave quebrada por dimensao do cubo
	If nZ == nPosTpSald
		cTpsald := Substr(cChave, aCubeAux[ nZ, 3], aCubeAux[ nZ, 4])
	Else
		aNivChave[nZ] := Substr(cChave, aCubeAux[ nZ, 3], aCubeAux[ nZ, 4])
	EndIf
Next //nZ
		
//**************************************
// Atualizacao dos movimentos diarios  *
//**************************************
If dbSeek(xFilial("CVX")+cConfig+cMoeda+cChave+DTOS(dData))

	//*************************
	// Altera saldo da chave  *
	//*************************
	RecLock("CVX",.F.)
	If cTipoMov == "C"
		CVX->CVX_SLDCRD += nValor
	ElseIf cTipoMov == "D"
		CVX->CVX_SLDDEB += nValor
	EndIf
	MsUnlock()
	CVX->( dbCommit() )
Else

	//**************************
	// Inclui chave com saldo  *
	//**************************
	RecLock("CVX",.T.)
	CVX->CVX_FILIAL := xFilial("CVX")
	CVX->CVX_CONFIG := cConfig
	CVX->CVX_DATA	:= dData
	CVX->CVX_MOEDA	:= cMoeda
	CVX->CVX_CHAVE 	:= cChave
	If cTipoMov == "C"
		CVX->CVX_SLDCRD := nValor
	ElseIf cTipoMov == "D"
		CVX->CVX_SLDDEB := nValor
	EndIf
		
	For nZ := 1 TO Len(aCubeAux)

		//grava a chave quebrada por dimensao do cubo
		If nZ == nPosTpSald
			nPosCpo := CVX->(FieldPos("CVX_TPSALD"))
		Else
			nPosCpo := CVX->(FieldPos("CVX_NIV"+StrZero(nZ, 2)))
		EndIf

		If nPosCpo > 0  //se o campo existe na tabela CVX entao grava
			CVX->(FieldPut(nPosCpo, Substr(cChave, aCubeAux[ nZ, 3], aCubeAux[ nZ, 4])))
		EndIf

	Next //nZ
							
	MsUnLock()
	CVX->( dbCommit() )
EndIf

//**************************************
// Atualizacao dos movimentos mensais  *
//**************************************
dbSelectArea("CVY")
If dbSeek(xFilial("CVY")+cConfig+cMoeda+cChave+DTOS(LastDay(dData)))
	//**************************
	// Altera saldo da chave   *
	//**************************
	RecLock("CVY",.F.)
	If cTipoMov == "C"
		CVY->CVY_SLDCRD += nValor
	ElseIf cTipoMov == "D"
		CVY->CVY_SLDDEB += nValor
	EndIf
	MsUnLock()
	AKS->( dbCommit() )
Else
	//***********************************
	//Pega o ultimo saldo de referencia *
	//***********************************
	dbSelectArea("CVY")
	dbSeek(xFilial("CVY")+cConfig+cMoeda+cChave+DTOS(LastDay(dData)-10),.T.)
	dbSkip(-1)
	If !Eof() .And. !Bof() .And. xFilial("CVY")+cConfig+cMoeda+cChave==CVY->CVY_FILIAL+CVY->CVY_CONFIG+CVY_MOEDA+CVY->CVY_CHAVE
		aSaldoIni := {{CVY->CVY_SLDCRD},{CVY->CVY_SLDDEB}}
	Else
		aSaldoIni := {{0},{0}}
	EndIf
	//**************************
	// Inclui chave com saldo  *
	//**************************
	RecLock("CVY",.T.)
	CVY->CVY_FILIAL := xFilial("CVY")
	CVY->CVY_CONFIG := cConfig
	CVY->CVY_MOEDA := cMoeda
	CVY->CVY_CHAVE 	:= cChave
	CVY->CVY_DATA	:= LastDay(dData)
	//****************************
	// Tratamento de Ano avaliar *
	//****************************
	/*If FieldPos("AKS_ANO") > 0
		AKS->AKS_ANO 	:= Str(YEAR(AKS->AKS_DATA),4)
		AKS->AKS_MESANO:= Str(MONTH(AKS->AKS_DATA),2)+AKS->AKS_ANO
		AKS->AKS_SEMANO:= If(MONTH(AKS->AKS_DATA)<=6,"1","2")+AKS->AKS_ANO
	EndIf*/
	
	If cTipoMov == "C"
		CVY->CVY_SLDCRD := aSaldoIni[1,1] + nValor
		CVY->CVY_SLDDEB += aSaldoIni[2,1]
	ElseIf cTipoMov == "D"
		CVY->CVY_SLDDEB += aSaldoIni[2,1] + nValor
		CVY->CVY_SLDCRD := aSaldoIni[1,1]
	EndIf
					
	For nZ := 1 TO Len(aCubeAux)

		//grava a chave quebrada por dimensao do cubo
		If nZ == nPosTpSald
			nPosCpo := CVY->(FieldPos("CVY_TPSALD"))
		Else
			nPosCpo := CVY->(FieldPos("CVY_NIV"+StrZero(nZ, 2)))
		EndIf

		If nPosCpo > 0  //se o campo existe na tabela CVY entao grava
			CVY->(FieldPut(nPosCpo, Substr(cChave, aCubeAux[ nZ, 3], aCubeAux[ nZ, 4])))
		EndIf

	Next //nZ
						
	MsUnLock()
	CVY->( dbCommit() )
EndIf

//***************************
// Atualiza saldo acumulado *
//***************************
dbSelectArea("CVY")
dbSeek(xFilial("CVY")+cConfig+cMoeda+cChave+Dtos(LastDay(dData)+1),.T.)
While !Eof() .And. xFilial("CVY")+cConfig+cMoeda+cChave==CVY->(CVY_FILIAL+CVY_MOEDA+CVY_CONFIG+CVY_CHAVE)
	RecLock("CVY",.F.)
	If cTipoMov == "C"
		CVY->CVY_SLDCRD += nValor

	ElseIf cTipoMov == "D"
		CVY->CVY_SLDDEB += nValor
	EndIf
	MsUnlock()
	CVY->( dbCommit() )
	dbSkip()
EndDo

//********************************************************************	
// Verifica a existencia da conta superior na configuração do saldo  *
//********************************************************************			
// Retirado o bloco de contas superiores. avaliar necessidade
UnLockByName(xFilial("CVX")+cConfig+cMoeda+cChave,.T.,.T.,.T.)		

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³CtbRetSld ³ AUTOR ³ Acacio Egas           ³ DATA ³ 25/11/09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Funcao de Retoorno dos saldos de uma entidade                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbRetSld(cConfig,cMoeda,cChave,dData)
Local aArea	:= GetArea()
Local aAreaCVY	:= CVY->(GetArea())
Local aSaldo 	:= {{0},{0}}
Local lQuery	:=	.F.
Local cQuery	:=	""
Local lContinua := .T.
Local cBetween  := ""

#IFDEF TOP
	IF TcGetDb() <> "AS/400"
		lQuery	:=	.T.
	Endif
#ENDIF		

dbSelectArea("CVX")
dbSetOrder(1)
	
dbSelectArea("CVY")
dbSetOrder(1)

If !lQuery
	
	lContinua := dbSeek(xFilial()+cConfig+cMoeda+cChave+Padr(cChave,Len(CVY->CVY_CHAVE)))

    If lContinua
		dbSelectArea("CVX")
		lContinua := dbSeek(xFilial("CVX")+cConfig+cMoeda+Padr(cChave,Len(CVX->CVX_CHAVE)))
    EndIf
    
    If lContinua
		dbSelectArea("CVY")
		
		If dbSeek(xFilial("CVY")+cConfig+cMoeda+Padr(cChave,Len(CVY->CVY_CHAVE))+DTOS(dData),.T.)
			aSaldo := {{CVY->CVY_SLDCRD},{CVY->CVY_SLDDEB}}
		Else
			dbSkip(-1)
			If !Eof() .And. !Bof() .And. xFilial("CVY")+cConfig+cMoeda+Padr(cChave,Len(CVY->CVY_CHAVE))==CVY->CVY_FILIAL+CVY->CVY_CONFIG+CVY->CVY_CHAVE
				dDataIni	:= CVY->CVY_DATA+1
				aSaldo		:= {{CVY->CVY_SLDCRD},{CVY->CVY_SLDDEB}}
				dbSelectArea("CVX")
				While dDataIni < dData
					dDataIni++
					If dbSeek(xFilial("CVX")+cConfig+cMoeda+Padr(cChave,Len(CVY->CVY_CHAVE))+DTOS(dDataIni))
						aSaldo[1,1]+= CVX->CVX_SLDCRD
						aSaldo[2,1]+= CVX->CVX_SLDDEB
					EndIf
				End
			Else
				dDataIni := FirstDay(dData-1)
				While dDataIni <= dData
					dbSelectArea("CVX")
					If dbSeek(xFilial("CVX")+cConfig+cMoeda+Padr(cChave,Len(CVY->CVY_CHAVE))+DTOS(dDataIni))
						aSaldo[1,1]+= CVX->CVX_SLDCRD
						aSaldo[2,1]+= CVX->CVX_SLDDEB

					EndIf
					dDataIni++
				End
					
			EndIf
		EndIf
	EndIf

Else            

	If aDtMensal == NIL
		aDtMensal := {}
		cQuery	:=	" SELECT  DISTINCT CVY_DATA "
		cQuery	+=	" FROM	"+RetSqlName('CVY')+" CVY "
		cQuery	+=	" WHERE "			
		cQuery	+=	" CVY_FILIAL = '"+CVY->(xFilial("CVY"))+"' AND " 
		cQuery	+=	" CVY_CONFIG = '"+cConfig  +"' AND " 
		cQuery	+=	" CVY_MOEDA = '" + cMoeda  +"' AND "
		cQuery	+=	" D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )       
		
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB3", .F., .F. )
		While QRYTRB3->(!Eof())
			aAdd(aDtMensal, QRYTRB3->CVY_DATA)
			QRYTRB3->(dbSkip())
		EndDo
		dbCloseArea()
	EndIf				
	dbSelectArea("CVX")
	dbSetOrder(1)
	If lSldChv 
		lContinua := .T.
	Else
		lContinua := MsSeek(xFilial("CVX")+cConfig+Padr(cChave,Len(CVX->CVX_CHAVE)))
	EndIf	
	If lContinua

	    If aScan(aDtMensal, DTOS(dData)) > 0

			cQuery	:=	"SELECT  R_E_C_N_O_ RECNO "
			cQuery	+=	" FROM	"+RetSqlName('CVY')+" CVY "
			cQuery	+=	" WHERE "			
			cQuery	+=	" CVY_FILIAL = '"+CVY->(xFilial("CVY"))+"' AND " 
			cQuery	+=	" CVY_CONFIG = '"+cConfig  +"' AND " 
			cQuery	+=	" CVY_MOEDA = '"+cMoeda  +"' AND "
			cQuery	+=	" CVY_CHAVE  = '"+Padr(cChave,Len(CVY->CVY_CHAVE))+"' AND " 
			cQuery	+=	" CVY_DATA = '"+DTOS(dData)+"' AND "
			cQuery	+=	" D_E_L_E_T_ = ' '"
				
			cQuery := ChangeQuery( cQuery )       

			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB2", .F., .F. )
			If QRYTRB2->(!Eof()) 

		    	dbSelectArea("CVY")
	            dbGoto(QRYTRB2->RECNO)
				aSaldo := {{CVY->CVY_SLDCRD},{CVY->CVY_SLDDEB}}
				lContinua := .F.								
			Else
				lContinua := .T.
	        EndIf
    	    QRYTRB2->( dbCloseArea() )
		
		EndIf	        
		
		If lContinua
			//descobre a data imediatamente anterior
			cQuery	:=	"SELECT  MAX(CVY_DATA) CVY_DTANT "
			cQuery	+=	" FROM	"+RetSqlName('CVY')+" CVY "
			cQuery	+=	" WHERE "			
			cQuery	+=	" CVY_FILIAL = '"+CVY->(xFilial('CVY'))+"' AND " 
			cQuery	+=	" CVY_CONFIG = '"+cConfig  +"' AND " 
			cQuery	+=	" CVY_MOEDA = '"+cMoeda  +"' AND "
			cQuery	+=	" CVY_CHAVE  = '"+Padr(cChave,Len(CVY->CVY_CHAVE))+"' AND " 
			cQuery	+=	" CVY_DATA < '"+dtos(dData)+"' AND "
			cQuery	+=	" D_E_L_E_T_ = ' '"
		
			cQuery := ChangeQuery( cQuery )       

			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB1", .F., .F. )
			
			If QRYTRB1->(!Eof() .And. !Empty(QRYTRB1->CVY_DTANT)) 
                //se achou utiliza data imediata anterior como base de saldo mensal
				cQuery	:=	"SELECT  R_E_C_N_O_ RECNO "
				cQuery	+=	" FROM	"+RetSqlName('CVY')+" CVY "
				cQuery	+=	" WHERE "			
				cQuery	+=	" CVY_FILIAL = '"+CVY->(xFilial("CVY"))+"' AND " 
				cQuery	+=	" CVY_CONFIG = '"+cConfig  +"' AND " 
				cQuery	+=	" CVY_MOEDA = '"+cMoeda  +"' AND "
				cQuery	+=	" CVY_CHAVE  = '"+Padr(cChave,Len(CVY->CVY_CHAVE))+"' AND " 
				cQuery	+=	" CVY_DATA = '"+QRYTRB1->CVY_DTANT+"' AND "
				cQuery	+=	" D_E_L_E_T_ = ' '"

				cQuery := ChangeQuery( cQuery )       
			
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
				If QRYTRB->(!Eof()) 
					dbSelectArea("CVY")
					dbGoto(QRYTRB->RECNO)
					dDataIni	:= CVY->CVY_DATA+1
					cBetween := " CVX_DATA BETWEEN '"+dtos(dDataIni)+"' AND '"+dtos(dData)+"' AND "
					aSaldo		:= {{CVY->CVY_SLDCRD},{CVY->CVY_SLDDEB}}
				Else
					cBetween := " CVX_DATA <= '"+dtos(dData)+"' AND "
				EndIf
				QRYTRB->( dbCloseArea() )
			Else
				cBetween := " CVX_DATA <= '"+dtos(dData)+"' AND "
			EndIf
			//fecha as querys
			QRYTRB1->( dbCloseArea() )
			 	
			cQuery	:=	"SELECT SUM(CVX_SLDCRD) CVX_SLDCRD, "
			cQuery	+=	" SUM(CVX_SLDDEB) CVX_SLDDEB "
			cQuery	+=	" FROM	"+RetSqlName('CVX')+" CVX "
			cQuery	+=	" WHERE "			
			cQuery	+=	" CVX_FILIAL = '"+CVX->(xFilial("CVX"))+"' AND " 
			cQuery	+=	" CVX_CONFIG = '"+cConfig  +"' AND " 
			cQuery	+=	" CVX_MOEDA = '"+cMoeda  +"' AND "
			cQuery	+=	" CVX_CHAVE  = '"+Padr(cChave,Len(CVY->CVY_CHAVE))+"' AND " 
			If !Empty(cBetween)
				cQuery	+=	cBetween
			EndIf	
			cQuery	+=	" D_E_L_E_T_= ' '"
			
			cQuery := ChangeQuery( cQuery )       

			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
			aSaldo[1,1]+= QRYTRB->CVX_SLDCRD
			aSaldo[2,1]+= QRYTRB->CVX_SLDDEB
			QRYTRB->( dbCloseArea() )
		EndIf
	EndIf
EndIf

RestArea(aAreaCVY)
//RestArea(aAreaAL1)

RestArea(aArea)
Return aSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTB_ChvCube ºAutor  ³ Acacio Egas        º Data ³ 25/11/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que monta os cubos do CTB de acordo com a tabela    º±±
±±º          ³ CT0 de Configuracao de Entidades Contabeis.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTB_ChvCube()

Local aArea		:= GetArea()
Local aAreaCT0	:= CT0->(GetArea())
Local aCube
Local nPosInic,nCpo
Local cId := "00"

//*********************************************
// Utilizada para forçar o tamanho dos campos *
//--------------------------------------------*
// Quando for utilizado mais campos deve ser  *
// criado um campo no CT0 com o tamanho da    *
// origem.                                    *
//*********************************************
Local aCpos := {{"CT1"	, TAMSX3("CT1_CONTA" )[1],"CT2_DEBITO"	,"CT2_CREDIT", "CT1_CTASUP"	, "POSICIONE('CT1',xFilial('CT1')+CCHAVE,'CT1_CONTA')"	},;
				{"CTT"	, TAMSX3("CTT_CUSTO" )[1],"CT2_CCD"		,"CT2_CCC"	 , "CTT_CCSUP"	, "POSICIONE('CTT',xFilial('CTT')+CCHAVE,'CTT_CUSTO')"	},;
				{"CTD"	, TAMSX3("CTD_ITEM"  )[1],"CT2_ITEMD"	,"CT2_ITEMC" , "CTD_ITSUP"	, "POSICIONE('CTD',xFilial('CTD')+CCHAVE,'CTD_ITEM')"	},;
				{"CTH"	, TAMSX3("CTH_CLVL"  )[1],"CT2_CLVLDB"	,"CT2_CLVLCR", "CTH_CLSUP"	, "POSICIONE('CTH',xFilial('CTH')+CCHAVE,'CTH_CLVL')"	}}

dbSelectArea("CT0")
dbSetOrder(1)
If dbSeek(xFilial("CT0"))
	Do While CT0->CT0_FILIAL==xFilial("CT0") .And. !CT0->(Eof())
		If aScan(aCpos,{|x| x[1]==Alltrim(CT0->CT0_ALIAS) })==0
			AADD(aCpos, {CT0->CT0_ALIAS, TAMSX3(CT0->CT0_CPOCHV)[1], "CT2_EC##DB", "CT2_EC##CR", CT0->CT0_CPOSUP, "POSICIONE('"+CT0->CT0_ALIAS+"',xFilial('"+CT0->CT0_ALIAS+"')+CCHAVE,'"+CT0->CT0_CPOCHV+"')"	} )
		EndIf
		CT0->(dbSkip())
	EndDo
EndIf

AADD(aCpos, {"SX5SL", TAMSX3("CT5_TPSALD")[1], "CT2_TPSALD", "CT2_TPSALD", nil, nil } )
				
dbSelectArea("CT0")
dbSetOrder(1)
If dbSeek(xFilial("CT0"))

	aCube := {}
	nPosInic := 1	
	aAdd(aCube, { "01", {} } )
	While CT0->( ! Eof() .And. CT0_FILIAL==xFilial("CT0") )
	    
	    If CT0->CT0_CONTR=="1"
			If !CT0->CT0_ALIAS$"CT1/CTT/CTD/CTH"
				nCpo	:= aScan(aCpos,{|x| x[1]==Alltrim(CT0->CT0_ALIAS) })
		   		aAdd(aCube[Len(aCube), 2], { CT0->CT0_ALIAS, CT0->CT0_ID, nPosInic, aCpos[nCpo,2] ,  {StrTran(aCpos[nCpo,3],"##",CT0->CT0_ID),StrTran(aCpos[nCpo,4],"##",CT0->CT0_ID)} } )
			Else
				nCpo	:= aScan(aCpos,{|x| x[1]==Alltrim(CT0->CT0_ALIAS) })
		   		aAdd(aCube[Len(aCube), 2], { CT0->CT0_ALIAS, CT0->CT0_ID, nPosInic, aCpos[nCpo,2] , {aCpos[nCpo,3],aCpos[nCpo,4]} })
			EndIf
			nPosInic += aCpos[nCpo,2]
			cId := CT0->CT0_ID
		EndIf
		CT0->(dbSkip())	   
	EndDo

	nCpo	:= aScan(aCpos,{|x| x[1]==Alltrim("SX5SL") })
   	aAdd(aCube[Len(aCube), 2], { "SX5SL", Soma1(cId), nPosInic, aCpos[nCpo,2], {aCpos[nCpo,3],aCpos[nCpo,4]} } )
		
EndIf
RestArea(aAreaCT0)
RestArea(aArea)

Return(aCube)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbReprCub  ºAutor  ³ Acacio Egas        º Data ³ 25/11/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de reprocessamento do saldo do cubo contabil.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbReprCub(nMoedIni,nMoedFin,cFilDe,cFilAte,dDataIni,cTpSald)

Local cAlias	:= "CT2"
Local cTipoMov




//*****************************************
// Limpa o saldo a partir da data inicial *
//*****************************************
DbSelectArea("CVX")
DbSetOrder(1)
DbSeek(xFilial("CVX")+"01")
Do While !CVX->(Eof()) .and. CVX->(CVX_FILIAL+CVX_CONFIG)==xFilial("CVX")+"01"

	If CVX->CVX_DATA<dDataIni .or.;
		 (CVX->CVX_MOEDA<StrZero(nMoedIni,2) .and. CVX->CVX_MOEDA>StrZero(nMoedFin,2)) .or.;
		 (CVX->CVX_TPSALD<>cTpSald)
		CVX->(DbSkip())
		Loop
	EndIf
	
	RecLock("CVX",.F.,.T.)
	DbDelete()
	MsUnLock()
	CVX->(DbSkip())
EndDo

DbSelectArea("CVY")
DbSetOrder(1)
DbSeek(xFilial("CVY")+"01")
Do While !CVY->(Eof()) .and. CVY->(CVY_FILIAL+CVY_CONFIG)==xFilial("CVY")+"01"

	If CVY->CVY_DATA<dDataIni .or.;
		 (CVY->CVY_MOEDA<StrZero(nMoedIni,2) .and. CVY->CVY_MOEDA>StrZero(nMoedFin,2)) .or.;
		 (CVY->CVY_TPSALD<>cTpSald)
		CVY->(DbSkip())
		Loop
	EndIf
	
	RecLock("CVY",.F.,.T.)
	DbDelete()
	MsUnLock()
	CVY->(DbSkip())
EndDo

//*********************************
// Efetua a atualização do Saldo  *
//*********************************
DbSelectArea("CT2")
DbSetOrder(1)
DbSeek(cFilDe)

Do While !(cAlias)->(Eof()) .and. (cAlias)->CT2_FILIAL>=cFilDe .and. (cAlias)->CT2_FILIAL<=cFilAte .and. DTOS(dDataIni)<=DTOS((cAlias)->CT2_DATA)
	If (cAlias)->(CT2_DC == '1' .Or. CT2_DC == '2')
		//********************
		// Debito ou Credito *
		//********************
		If (cAlias)->CT2_DC=="1"
			cTipoMov	:= "D"
		Else
			cTipoMov	:= "C"
		EndIf	
		CtbAtuSld(cAlias,"01",(cAlias)->CT2_MOEDLC,cTipoMov,(cAlias)->CT2_VALOR,(cAlias)->CT2_DATA)
	ElseIf (cAlias)->CT2_DC == '3'
		//******************
		// Partida Dobrada *
		//******************
		CtbAtuSld(cAlias,"01",(cAlias)->CT2_MOEDLC,"D",(cAlias)->CT2_VALOR,(cAlias)->CT2_DATA)
		CtbAtuSld(cAlias,"01",(cAlias)->CT2_MOEDLC,"C",(cAlias)->CT2_VALOR,(cAlias)->CT2_DATA)
	EndIf
	(cAlias)->(DbSkip())
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT7BlnQry ºAutor  ³Simone Mie Sato     º Data ³  26/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna alias TRBTMP com a composição dos saldos Conta x    º±±
±±º          ³Item Cotnabil                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbRunCube(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cEC05Ini,cEC05Fim,cMoeda,cTpSald,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,cMoedaDsc,aSelFil,dDtCorte,lTodasFil,aTmpFil)

Local cQuery		:= ""
Local aAreaQry		:= GetArea()		/// array com a posição no arquivo original
Local aTamVlr		:= TAMSX3("CT4_DEBITO")
Local cCampUSU		:= ""
Local aStrSTRU		:= {}
Local nStruLen		:= 0
Local nStr			:= 1
Local lCT1EXDTFIM	:= CtbExDtFim("CT1") 
Local cQryFil		:= ""
Local nPosCT1
Local nPosE05
Local cAliasE05
Local cTmpCVXFil
Local cCpoChv
Local cCpoNormal
Local cCpoEntSup
Local cCpoDsc
Local cEntPrf

DEFAULT lImpAntLP := .F.
DEFAULT dDataLP	  := CTOD("  /  /  ")
DEFAULT cMoedaDsc := '01'
DEFAULT aSelFil	:= {}
DEFAULT dDtCorte  := CTOD("  /  /  ")
DEFAULT lTodasFil := .F.
DEFAULT aTmpFil	:= {}

If aCubsCTB == NIL
	aCubsCTB := CTB_ChvCube()
EndIf

DbSelectArea('CT0')
DbSetOrder(1)
If DbSeek( xFilial('CT0') + '05' )
	cAliasE05 := CT0->CT0_ALIAS
	cCpoChv := CT0->CT0_CPOCHV
	cCpoDsc := CT0->CT0_CPODSC
	If !Empty(CT0->CT0_CPOSUP)
		cCpoEntSup := "ECY."+CT0->CT0_CPOSUP
	Else
		cCpoEntSup := "' '"
	EndIf
Else
	cAliasE05 := "CV0"
	cCpoChv := "CV0_CODIGO"
	cCpoDsc := "CV0_DESC"
	cCpoEntSup := "ECY.CV0_ENTSUP"
EndIf
If cAliasE05 == "CV0"
	cCpoNormal := "ECY.CV0_NORMAL"
Else
	cCpoNormal := "'1'"
EndIf
If left(cAliasE05,1)=='S'
	cEntPrf := substr(cAliaE05,2,2)
Else
	cEntPrf := cAliasE05
EndIf


nPosCT1 := aScan( aCubsCTB[1,2] , {|x| x[1]=="CT1" })
nPosE05 := aScan( aCubsCTB[1,2] , {|x| x[1]==cAliasE05 })

If Empty(nPosCT1) .or. Empty(nPosE05)

	Return

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTodasFil
	cQryFil := " CVX_FILIAL " + GetRngFil( aSelFil, "CVX", .T., @cTmpCVXFil )
	aAdd(aTmpFil, cTmpCVXFil)
Endif

cQuery := " SELECT ECX.CT1_CONTA ECX,ECX.CT1_NORMAL ECXNORMAL, ECX.CT1_RES ECXRES, ECX.CT1_CTASUP ECXSUP,ECX.CT1_DESC01 ECXDESC, "

cQuery += " ECY."+cCpoChv+" ECY,"+cCpoNormal+" ECYNORMAL, "+cCpoEntSup+" ECYSUP,ECY."+cCpoDsc+" ECYDESC, "

// TRATAR DATA DE EXISTENTCIA
//If lCT1EXDTFIM
//	cQuery += "     CT1_DTEXSF CT1DTEXSF, "
//EndIf

//***************************
// Calculo o saldo anterior *
//***************************
cQuery += " 		(SELECT SUM(CVX_SLDDEB) "
cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CVX_DATA <  '"+DTOS(dDataIni)+"' "
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'
	cQuery += " 			AND CVX_DATA >=  '"+DTOS(dDtCorte)+"' "
Endif
cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTDB, "  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'
	cQuery += " 		(SELECT SUM(CVX_SLDDEB) "
	cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
	cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
	cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf
	
	cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVX_DATA <  '"+DTOS(dDtCorte)+"' "
	cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
	cQuery += "  SLDANTCTDB, "  
EndIf

If lImpAntLP
	//**********************************************************************
	// Sera tratado pela tabela CVZ/ ainda nao contemplada nesta alteração *
	//**********************************************************************
	/*
	cQuery += " 		(SELECT SUM(CVX_SLDDEB) "
	cQuery += "			 	FROM "+RetSqlName("CVY")+" CVY "
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ECX.CV0_CODIGO	= CVY_NIV" + "01" + " "

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVY_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVY_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVY_DATA <  '"+DTOS(dDataIni)+"' AND CVY_DATA >=  '"+DTOS(FirstDay(dDataIni))+"' "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³data de corte para calculo do saldo anterior - Usado em Portugal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
	//	cQuery += " 			AND CVY_DATA >=  '"+DTOS(dDtCorte)+"' "
	//Endif

	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"	
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTDB, "  

	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 		(SELECT SUM(CT7_DEBITO) "
		cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
		cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
		cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' " 
		cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"
		cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
		cQuery += "  SLLPATCTDB, " 
	Endif
	*/	
EndIf

cQuery += " 	  	(SELECT SUM(CVX_SLDCRD) "
cQuery += " 			FROM "+RetSqlName("CVX")+" CVX "
cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CVX_DATA <  '"+DTOS(dDataIni)+"' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
	cQuery += " 			AND CVX_DATA >=  '"+DTOS(dDtCorte)+"' "
Endif

cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
cQuery += "  SALDOANTCR, "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
	cQuery += " 		(SELECT SUM(CVX_SLDCRD) "
	cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
	cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
	cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVX_DATA <  '"+DTOS(dDtCorte)+"' "
	cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
	cQuery += "  SLDANTCTCR, "
Endif
          
If lImpAntLP
//**********************************************************************
// Sera tratado pela tabela CVZ/ ainda nao contemplada nesta alteração *
//**********************************************************************
/*	cQuery += " 	(SELECT SUM(CT7_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA <  '"+DTOS(dDataIni)+"' "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³data de corte para calculo do saldo anterior - Usado em Portugal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 			AND CT7_DATA >=  '"+DTOS(dDtCorte)+"' "
	Endif                      

	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  SLDLPANTCR, "          

	If ! Empty( dDtCorte ) .And. Valtype( dDtCorte ) == 'D'  .And. dDtCorte <> Nil
		cQuery += " 		(SELECT SUM(CT7_CREDIT) "
		cQuery += "			 	FROM "+RetSqlName("CT7")+" CT7 "
		cQuery += " 			WHERE " + cQryFil
		cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
		cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
		cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
		cQuery += " 			AND CT7_DATA <  '"+DTOS(dDtCorte)+"' " 
		cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"
		cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
		cQuery += "  SLLPATCTCR, " 
	Endif
*/
EndIf

//************************
// Calculo o saldo Atual *
//************************

cQuery += " 		(SELECT SUM(CVX_SLDDEB) "
cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CVX_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
cQuery += "  SALDODEB, " 

If lImpAntLP
/*	cQuery += " 		(SELECT SUM(CVX_SLDDEB) "
	cQuery += "			 	FROM "+RetSqlName("CVY")+" CVY "
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ECX.CV0_CODIGO	= CVY_NIV" + "01" + " "

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVY_CONFIG = '05' "
	Else
		cQuery += " 			AND CVY_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVY_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVY_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVY_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPDEB, "
*/
EndIf

cQuery += " 		(SELECT SUM(CVX_SLDCRD) "
cQuery += " 			FROM "+RetSqlName("CVX")+" CVX "
cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
cQuery += " 			AND CVX_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
cQuery += " 			AND CVX.D_E_L_E_T_ = '') "
cQuery += "  SALDOCRD "

If lImpAntLP
/*	cQuery += ", 		(SELECT SUM(CT7_CREDIT) "
	cQuery += " 			FROM "+RetSqlName("CT7")+" CT7 "
	cQuery += " 			WHERE " + cQryFil
	cQuery += " 			AND ARQ.CT1_CONTA	= CT7_CONTA "
	cQuery += " 			AND CT7_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CT7_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CT7_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += "				AND CT7_LP = 'Z' AND ((CT7_DTLP <> ' ' AND CT7_DTLP >= '"+DTOS(dDataLP)+"') OR (CT7_DTLP = '' AND CT7_DATA >= '"+DTOS(dDataLP)+"'))"		
	cQuery += " 			AND CT7.D_E_L_E_T_ = '') "
	cQuery += "  MOVLPCRD "
*/
EndIf

cQuery += " 	FROM "+RetSqlName("CT1")+" ECX," +RetSqlName(cAliasE05)+" ECY "
cQuery += " 	WHERE ECX.CT1_FILIAL = '" + xFilial("CT1") + "' AND ECY."+cEntPrf+"_FILIAL = '" + xFilial(cAliasE05) + "'"
cQuery += " 	AND ECX.CT1_CONTA BETWEEN '"+cContaIni+"' AND '"+cContaFim+"' "
//cEC05Ini := "      "
//cEC06Fim := "ZZZZZZ"
If cPaisLoc <> "COL" .and. cAliasE05 == "CV0"
	cQuery += " 	AND ECY.CV0_PLANO='05' "
EndIf
cQuery += " 	AND ECX.CT1_CONTA BETWEEN '"+cEC05Ini+"' AND '"+cEC05Fim+"' "
cQuery += " 	AND ECX.CT1_CLASSE = '2' "
If cAliasE05 == "CV0"
	cQuery += " 	AND ECY.CV0_CLASSE = '2' "
EndIf

If !Empty(aSetOfBook[1])										// SE HOUVER CODIGO DE CONFIGURAÇÃO DE LIVROS
	cQuery += " 	AND ECX.CT1_BOOK LIKE '%"+aSetOfBook[1]+"%' "  // FILTRA SOMENTE CONTAS DO MESMO SETOFBOOKS
Endif
cQuery += " 	AND ECX.D_E_L_E_T_ = ' ' AND ECY.D_E_L_E_T_ = ' '"

    
If !lVlrZerado //.And. !lImpAntLP	//Se considerar posicao anterior LP sera verificado na gravacao do arquivo de trabalho
	cQuery += " 	AND	((SELECT ROUND(SUM(CVX_SLDDEB),2)- ROUND(SUM(CVX_SLDCRD),2) "		
	cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
	cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
	cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVX_DATA <  '"+DTOS(dDataIni)+"' "
	cQuery += " 			AND CVX.D_E_L_E_T_ = '') <> 0 "
	cQuery += " 	OR "	
	cQuery += " 			(SELECT SUM(CVX_SLDDEB)  "
	cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
	cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
	cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVX_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND CVX.D_E_L_E_T_ = '')<> 0 "
	cQuery += " 	OR "	
	cQuery += " 			(SELECT SUM(CVX_SLDCRD)  "
	cQuery += "			 	FROM "+RetSqlName("CVX")+" CVX "
	cQuery += " 			WHERE  CVX_FILIAL ='" + xFilial("CVX") + "' "
	cQuery += " 			AND ECX.CT1_CONTA	= CVX_NIV" + StrZero(nPosCT1,2) + " AND ECY."+cCpoChv+" = CVX_NIV" + StrZero(nPosE05,2)

	If lCtbIsCube .And. CtbIsCube()
		cQuery += " 			AND CVX_CONFIG = '05' "
	Else
		cQuery += " 			AND CVX_CONFIG = '01' "
	EndIf

	cQuery += " 			AND CVX_MOEDA = '"+cMoeda+"' "
	cQuery += " 			AND CVX_TPSALD = '"+cTpSald+"' "
	cQuery += " 			AND CVX_DATA BETWEEN '" + DTOS(dDataIni) + "' AND '"+ DTOS(dDataFim) + "' "		
	cQuery += " 			AND CVX.D_E_L_E_T_ = '')<> 0) "	
Endif
	
cQuery := ChangeQuery(cQuery)		   

If Select("TRBTMP") > 0
	dbSelectArea("TRBTMP")
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.F.)

TcSetField("TRBTMP","SALDOANTDB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOANTCR","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDODEB","N",aTamVlr[1],aTamVlr[2])	
TcSetField("TRBTMP","SALDOCRD","N",aTamVlr[1],aTamVlr[2])	

/*
If lCT1EXDTFIM
	TCSetField("TRBTMP","CT1DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXSF","D",8,0)	
	TCSetField("TRBTMP","CT1_DTEXIS","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLIN","D",8,0)
	TCSetField("TRBTMP","CT1_DTBLFI","D",8,0)
EndIf 
*/
If lImpAntLP
/*
	TcSetField("TRBTMP","SLDLPANTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDLPANTCR","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPDEB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","MOVLPCRD","N",aTamVlr[1],aTamVlr[2])	    
*/
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³data de corte para calculo do saldo anterior - Usado em Portugal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty( dDtCorte )
	TcSetField("TRBTMP","SLDANTCTDB","N",aTamVlr[1],aTamVlr[2])	
	TcSetField("TRBTMP","SLDANTCTCR","N",aTamVlr[1],aTamVlr[2])	

	If lImpAntLP
		TcSetField("TRBTMP","SLLPATCTDB","N",aTamVlr[1],aTamVlr[2])	
		TcSetField("TRBTMP","SLLPATCTCR","N",aTamVlr[1],aTamVlr[2])	
	Endif
Endif
RestArea(aAreaQry)

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbSldCubo³ Autor ³ TOTVS                 ³ Data ³ 27.05.10 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Saldo da Entidade                                        			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbSldCubo(aEntidades,aDataIni,aDataFim,cMoeda,cTpSald,aSelFil) 		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nDebito,nCredito}                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array Endidades {'Conta Inicial','Conta Final'}     		    ³±±
±±³          ³ ExpA2 = Array data Inicial                                 		    ³±±
±±³          ³ ExpA3 = Array data final                                   		    ³±±
±±³          ³ ExpC4 = Moeda                                            		    ³±±
±±³          ³ ExpC5 = Tipo de Saldo                                       		    ³±± 
±±³          ³ ExpA6 = Array de  filiais                                		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function CtbSldCubo(aEntdIni,aEntdFim,dDataIni,dDataFim,cMoeda,cTpSald,aSelFil, lMantemTmp)
Local aAreaAtu	:= GetArea()
Local nSaldoAtu	:= 0
Local nDebito	:= 0
Local nCredito	:= 0
Local nAtuDeb	:= 0
Local nAtuCrd	:= 0
Local nSaldoAnt	:= 0
Local nAntDeb	:= 0
Local nAntCrd	:= 0
Local oCubeSldRng 
Local cCodCubo 	:= StrZero(Len(aEntdIni),2)
Local nY		:= 0 
Local aDataIni	:= {}
Local aDataFim	:= {}

Local nEntidade	:= Len(aEntdIni)

DEFAULT lMantemTmp	:= .F.

If Empty(dDataIni)
	dDataIni := Ctod("01/01/80")
EndIf

// Variavel data inicial
AADD(aDataIni,Ctod("01/01/80"))	// Data Anterior Inicio
AADD(aDataIni,dDataIni)			// Data Atual Inicio
                                             
AADD(aDataFim,dDataIni-1)		// Data Anterior Final 
AADD(aDataFim,dDataFim)			// Data Atual Final

/* Cria Classe Ctb_Exec_Cube Objeto --> oCubeSldRng */
oCubeSldRng := Ctb_Exec_Cube():New(cCodCubo,cMoeda,cTpSald,nEntidade,Len(aDataFim))

/* Cria arquivo temporario no TOP retornando nome do arquivo */
If !lMantemTmp // chamada N vezes - sem necessidade de recriar o mesmo TMP
	cArquivo	:= oCubeSldRng:CtbCriaTemp()
Else
	If __cArqEnt == NIL // primeira vez que chama a função
		cArquivo	:= oCubeSldRng:CtbCriaTemp()
		__cArqEnt	:= cArquivo
	Else
		cArquivo	:= __cArqEnt
		dbSelectArea(__cArqEnt)
		Zap
	Endif
	conout(cArquivo)
Endif

For nY:=1 To nEntidade
	oCubeSldRng:Set_Level_Cube(nY)

	oCubeSldRng:oStructCube:Ctb_Set_IniParam(nY, aEntdIni[nY])          //aqui colocado parametro inicial
	oCubeSldRng:oStructCube:Ctb_Set_FimParam(nY, aEntdFim[nY])			// parametro final
	/* Atualiza a propriedade aQueryDim */
	oCubeSldRng:CtbCriaQueryDim()
Next nY

oCubeSldRng:Set_Level_Cube(nEntidade)

oCubeSldRng:Set_aSelFil(aSelFil)

/* Monta query com a propriedade aQueryDim */
oCubeSldRng:CtbCriaQry(.F./*lMovimento*/, aDataIni/*aDtIni*/, aDataFim/*aDtFim*/, cArquivo, .T./*lAllNiveis*/, .F./* lFechamento*/)

/* Popular tabela temporaria */
oCubeSldRng:CtbPopulaTemp(cArquivo)

dbSelectArea(cArquivo)
dbGoTop()
While (cArquivo)->(!Eof())

	// Saldo na data
	nDebito		+= (cArquivo)->CVX_SLDB02
	nCredito	+= (cArquivo)->CVX_SLCR02

	//Saldo Atual
	nSaldoAtu	+= (cArquivo)->CVX_SALD02
	nAtuDeb		+= (cArquivo)->CVX_SLDB02
	nAtuCrd		+= (cArquivo)->CVX_SLCR02

	//Saldo Anterior    
	nSaldoAnt	+= (cArquivo)->CVX_SALD01
	nAntDeb		+= (cArquivo)->CVX_SLDB01
	nAntCrd 	+= (cArquivo)->CVX_SLCR01

	(cArquivo)->(DbSkip())

EndDo

If !lMantemTmp
	If Select(cArquivo) > 0
		DbSelectArea(cArquivo)
		DbCloseArea()
		MsErase(cArquivo,,"TOPCONN")
	EndIf
	oCubeSldRng:ErasedFiles()
EndIf

RestArea(aAreaAtu)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbParCubo  ³ Autor ³ TOTVS                ³ Data ³ 09/06/2010		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega o arquivo TXT com os valores do filtro por entidades       	³±± 
±±³			 ³Caso o arquivo não exista, a função o cria.							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbParCubo(lLeitura)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                               	    		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lLeitura	   = Leitura / Gravacao                         	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CtbParCubo(lLeitura,cArquivo)

Local nBytes := 0
Local nTamArq
Local xBuffer
Local nLinha := 0
Local cNomeArq	:= "" //"CTBPARCUBO.INI"  

Default cArquivo := "CTBPARCUBO" 

cNomeArq := cArquivo + ".INI"

//Caso a matriz esteja nula, eu leio o CTBGEREN.INI
If lLeitura

	IF !file(cNomeArq)
		nHdlGer := MSFCreate(cNomeArq,0)
		IF nHdlGer == -1
			HELP(" ",1,"CTB_ERROR")
			Final("Erro F_"+str(ferror(),2)+" em " + cNomeArq)
		Endif
		Fclose(nHdlGer)
	EndIf

	nHdlGer := FOPEN(cNomeArq,64)

	If nHdlGer <0
		HELP(" ",1,"CTB_ERROR")
		Final(cNomeArq)
	EndIf

	nTamArq:=FSEEK(nHdlGer,0,2)		// VerIfica tamanho do arquivo
	FSEEK(nHdlGer,0,0)					// Volta para inicio do arquivo

	While nBytes<nTamArq
		xBuffer:=Space(72)
		FREAD(nHdlGer,@xBuffer,72)
		nLinha++
		If nLinha <= Len(aEntidades)
			aEntidades[nLinha]:= PadR(Alltrim(xBuffer), Len(aEntidades[nLinha]) )
		Endif
		nBytes+=70
		Dbskip()
	EndDo
Else
	nHdlGer := MSFCreate(cNomeArq,0)
	IF nHdlGer == -1
		HELP(" ",1,"CTB_ERROR")
		Final("Erro F_"+str(ferror(),2)+" em "+cNomeArq)
	Endif
	
	For nLinha:=1 To Len(aEntidades)	
		fWrite(nHdlGer,Left(aEntidades[nLinha] + Space(70), 70) +chr(13)+chr(10))
	Next	

EndIf  

fClose(nHdlGer)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbCfCubo   ³ Autor ³ TOTVS                ³ Data ³ 09.06.2010		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a tela com as perguntas referentes ao filtro por entidades     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbCfCubo(cCodSel)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodSel	   = codigo da entidade selecionada         			   	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbCfCubo(cCodSel,cArquivo,lWhenConta)

Local nOpca 	:= 1  
Local nPos		:= 0
Local nReg		:= 0
Local nEntidades:= 0
Local nX,nY		:= 0 
Local nEscolha	:= Val(cCodSel)

Local cPerg1	:= STR0030 //"Da Conta ?"
Local cPerg2	:= STR0031 //"Ate a Conta ?"
Local cPerg3	:= STR0032//"Do Centro de Custo ?" 
Local cPerg4	:= STR0033//"Ate o Centro de Custo ?"
Local cPerg5	:= STR0034//"Do Item ?"
Local cPerg6	:= STR0035//"Ate o Item ?"
Local cPerg7	:= STR0036//"Da Classe de Valor ?"
Local cPerg8	:= STR0037//"Ate a Classe de Valor ?" 

Local cPEnt05A	:= ""
Local cPEnt05B	:= ""                     
                     
Local cPEnt06A	:= ""
Local cPEnt06B	:= ""

Local cPEnt07A	:= ""
Local cPEnt07B	:= ""

Local cPEnt08A	:= ""
Local cPEnt08B	:= ""

Local cPEnt09A	:= ""
Local cPEnt09B	:= ""

Local cF3Conta	:= "CT1"
Local cF3Custo	:= "CTT"
Local cF3Item	:= "CTD"
Local cF3CLVL	:= "CTH"   

Local cF3Ent05	:= "" 
Local cF3Ent06	:= ""
Local cF3Ent07	:= ""
Local cF3Ent08	:= ""
Local cF3Ent09	:= "" 
Local bBlock
Local bBlock2   

Local nPosTela 	:= 0  

Local aEntidRet := {}             

Local oDlg		:= nil	//Acrescentado por Fernando Radu Muscalu em 30/09/11

Default cArquivo := "CTBPARCUBO"   
Default lWhenConta := .t.  


If nEscolha >= 5
	For nY:=5 To nEscolha 
		bBlock := '{|| cF3Ent'+ aEstrCT0[nY][1] + ':= "' + aEstrCT0[nY][4] + '" }'  
		bBlock2 := '{|| cPEnt'+ aEstrCT0[nY][1] + 'A := Alltrim("'+aEstrCT0[nY][3]+'") + " '+STR0038 +' " ,cPEnt'+ aEstrCT0[nY][1] + 'B := Alltrim("'+aEstrCT0[nY][3]+'") + " '+STR0039+' " }' //De ?##"Até"		 
		Eval(&bBlock) 
		Eval(&bBlock2)
	Next nY
EndIf

//nPosTela := 130 + ( nQtdEntid * 50 ) 
nPosTela := 130 + ( nEscolha * 50 )

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0040) FROM 33,25 TO nPosTela,410 PIXEL //"Config. Parametros"
//	@ 001,005 TO 130, 190 OF oDlg PIXEL
	nPos := 4
	// Entidade 01 
	If nEscolha >= 1
		@ nPos,008 	SAY cPerg1 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[1] Pict "@!" F3 cF3Conta When lWhenConta Valid CtbVldEntCubo( 1 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
		
		nPos += 15		
		@ nPos,008 	SAY cPerg2 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[2] Pict "@!" F3 cF3Conta When lWhenConta Valid CtbVldEntCubo( 1 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
    EndIf
                  
 	// Entidade 02   
 	If nEscolha >= 2
 		nPos += 15
		@ nPos,008 	SAY cPerg3 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[3] Pict "@!" F3 cF3Custo Valid CtbVldEntCubo( 2 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
	              
 		nPos += 15	
		@ nPos,008 	SAY cPerg4 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[4] Pict "@!" F3 cF3Custo Valid CtbVldEntCubo( 2 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
	EndIf 
	
	// Entidade 03 
	If nEscolha >= 3
 		nPos += 15	
		@ nPos,008 	SAY cPerg5 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[5] Pict "@!" F3 cF3Item Valid CtbVldEntCubo( 3 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 

 		nPos += 15	
		@ nPos,008 	SAY cPerg6 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[6] Pict "@!" F3 cF3Item Valid CtbVldEntCubo( 3 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 
	EndIf    
	
	// Entidade 04	
	If nEscolha >= 4
 		nPos += 15	
		@ nPos,008 	SAY cPerg7 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[7] Pict "@!" F3 cF3CLVL Valid CtbVldEntCubo( 4 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 

 		nPos += 15		
		@ nPos,008 	SAY cPerg8 SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[8] Pict "@!" F3 cF3CLVL Valid CtbVldEntCubo( 4 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON  
	EndIf    	
	// Entidade 05
	If nEscolha >= 5	
		nPos += 15
		@ nPos,008 	SAY cPEnt05A SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[9] Pict "@!" F3 cF3Ent05 Valid CtbVldEntCubo( 5 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 

		nPos += 15	
		@ nPos,008 	SAY cPEnt05B SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[10] Pict "@!" F3 cF3Ent05 Valid CtbVldEntCubo( 5 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 	
	EndIf	
	// Entidade 06	    
	If nEscolha >= 6		
		nPos += 15		
		@ nPos,008 	SAY cPEnt06A SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[11] Pict "@!" F3 cF3Ent06 Valid CtbVldEntCubo( 6 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
	                
		nPos += 15	
		@ nPos,008 	SAY cPEnt06B SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[12] Pict "@!" F3 cF3Ent06 Valid CtbVldEntCubo( 6 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 	
	EndIf	
	// Entidade 07	    
	If nEscolha >= 7		
		nPos += 15	
		@ nPos,008 	SAY cPEnt07A SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[13] Pict "@!" F3 cF3Ent07 Valid CtbVldEntCubo( 7 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 
	
		nPos += 15	
		@ nPos,008 	SAY cPEnt07B SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[14] Pict "@!" F3 cF3Ent07 Valid CtbVldEntCubo( 7 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON	
	EndIf		
	// Entidade 08	    
	If nEscolha >= 8		
		nPos += 15		
		@ nPos,008 	SAY cPEnt08A SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[15] Pict "@!" F3 cF3Ent08 Valid CtbVldEntCubo( 8 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 
	                
		nPos += 15	
		@ nPos,008 	SAY cPEnt08B SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[16] Pict "@!" F3 cF3Ent08 Valid CtbVldEntCubo( 8 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON
	EndIf		
	// Entidade 09      
	If nEscolha == 9		
		nPos += 15		
		@ nPos,008 	SAY cPEnt09A SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[17] Pict "@!" F3 cF3Ent09 Valid CtbVldEntCubo( 9 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 
	
		nPos += 15	
		@ nPos,008 	SAY cPEnt09B SIZE 90, 7 OF oDlg PIXEL  
		@ nPos,090 	MSGET aEntidades[18] Pict "@!" F3 cF3Ent09 Valid CtbVldEntCubo( 9 ) SIZE 60,10 OF oDlg PIXEL HASBUTTON 	 	
	EndIf		
	DEFINE SBUTTON FROM 05, 156 TYPE 1 ACTION (nOpca := 1,oDlg:End())ENABLE OF oDlg
  
	DEFINE SBUTTON FROM 18, 156 TYPE 2 ACTION (nOpca:=0,oDlg:End()) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT (nOpca := 0, .T.)	// Zero nOpca caso 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao do arquivo de parametrizacao de entidades  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA = 1
	CtbParCubo(.f.,cArquivo)
Endif                                                               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao do retorno de entidades para processamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nY := 1
For nX := 1 TO nEscolha
	AADD(aEntidRet,{aEntidades[nY],aEntidades[nY+1]})
	nY:= nY+2
Next nX

Return(aEntidRet) 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtbVldEntCubo³ Autor ³ Totvs              ³ Data ³ 06/01/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a entidade na emissao do relatorio.      			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbVldEntCubo( nEntidade )                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero da entidade a ser validada                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CtbVldEntCubo( nEntidade )
Local aArea		:= GetArea()
Local aAreaCT0	:= CT0->( GetArea() )
Local aAreaAl	:= {}
Local cAlias	:= ""
Local cStr		:= &( ReadVar() )
Local lRet		:= .T.
Local aIndexes
Local cAliasQry	:= ""

If FindFunction("CTBEntGtIn")
	aIndexes := CTBEntGtIn()
Else
	aIndexes := {{1, 5},{1, 5},{1, 5},{1, 5},{1, 3},{1, 3},{1, 3},{1, 3},{1, 3}}
EndIf

// Quando os parametros sao carregados do arquivo INI eles vem com chr 10 e 13.
cStr := StrTran( cStr, chr(10), "" )
cStr := StrTran( cStr, chr(13), "" )

If !Empty( cStr ) .AND. cStr < "ZZ"


	DbSelectArea( "CT0" )
	CT0->( DbSetOrder( 1 ) ) //CT0_FILIAL+CT0_ID
	If CT0->( DbSeek( xFilial( "CT0" ) + StrZero( nEntidade, TamSX3( "CT0_ID" )[1] ) ) )
		cAlias 	:= CT0->CT0_ALIAS
		aAreaAl	:= (cAlias)->( GetArea() )

		If cAlias == "CV0"
			lRet := .F.
						
			#IFDEF TOP
			
		        cAliasQry:=GetNextAlias()
		        BeginSql Alias cAliasQry
		        SELECT CV0_CODIGO
		        FROM %table:CV0% 
		        WHERE	CV0_FILIAL = %xfilial:CV0% AND
		                CV0_CODIGO = %Exp:cStr% AND 
		                %notDel%
		        EndSql
		        (cAliasQry)->(DbGoTop())
		        If (cAliasQry)->(!Eof())
		            lRet := .T.
		        EndIf
		        (cAliasQry)->(DbCloseArea())
		        		        
		    #ELSE			
		    
				DbSelectArea( "CV0" )
				CV0->( DbSetOrder( 1 ) ) //CV0_FILIAL+CV0_PLANO+CV0_CODIGO
				CV0->( DbGoTop() )
				DbSeek(xFilial("CV0"))
				While CV0->( !Eof() ) .AND. xFilial( "CV0" ) == CV0->CV0_FILIAL
					If CV0->CV0_CODIGO == cStr
						lRet := .T.
						Exit
	                EndIf
	                
	                CV0->( DbSkip() )
				End
				
			#ENDIF	
			
		Else		
			DbSelectArea( cAlias )
			(cAlias)->( DbSetOrder( aIndexes[nEntidade][1] ) )
			If !(cAlias)->( DbSeek( xFilial( cAlias ) + cStr ) )
				lRet := .F.
			EndIf
		EndIf

		If !lRet
			Help( " ", 1, "NOENTID" )
		EndIf

		RestArea( aAreaAl )
	EndIf
EndIf

RestArea( aAreaCT0 )
RestArea( aArea )

Return lRet

Function CtbDelArq(cArquivo)

If Select(__cArqEnt) > 0
	DbSelectArea(__cArqEnt)
	DbCloseArea()
	MsErase(__cArqEnt,,"TOPCONN")
EndIf

Return
